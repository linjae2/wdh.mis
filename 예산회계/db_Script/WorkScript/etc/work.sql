begin 
 select b.meddept,                                                                 
        b.deptname,                                                                
        isnull(sum(a.misuamt1),0) misuamt1,                                        
        isnull(sum(a.misuamt2),0) misuamt2,                                        
        isnull(sum(a.misuamt3),0) misuamt3,                                        
        isnull(sum(a.misuamt4),0) misuamt4,                                        
        isnull(sum(a.misuamt5),0) misuamt5,                                        
        isnull(sum(a.spcmisuamt),0) spcmisuamt,                                    
        isnull(sum(a.rcpamt),0)   rcpamt,                                          
        isnull(sum(a.misuamt1 + a.misuamt2 + a.misuamt3 + a.misuamt4 + a.misuamt5 +
                   spcmisuamt),0) totamt                                           
 from                                                                              
 (                                                                                 
 select b.meddept,                                                                 
        c.deptname,                                                                
        case when left(a.pattype,1) = '5' and left(a.patno,1) <> 'S'then       
             a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1             
             else 0                                                                
        end misuamt1,                                                              
        case when left(a.pattype,1) = '1' and left(a.patno,1) <> 'S'then       
             a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1             
             else 0                                                                
        end misuamt2,                                                              
        case when left(a.pattype,1) = '2' and left(a.patno,1) <> 'S'then       
             a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1             
             else 0                                                                
        end misuamt3,                                                              
        case when left(a.pattype,1) = '4' and left(a.patno,1) <> 'S'then       
             a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1             
             else 0                                                                
        end misuamt4,                                                              
        case when left(a.patno,1) = 'S' then                                     
             a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1             
             else 0                                                                
        end misuamt5,                                                              
        isnull(a.spcmisuamt,0)  spcmisuamt,                                        
        a.rcpamt                                                                   
 from acungmst a, apoejubt b, codeptmt c                                           
 where a.uncdate >= convert(datetime, '2006/02/07 00:00:00')   
   and a.uncdate <= convert(datetime, '2006/02/07 23:59:59')   
   and a.owflag = 'O'                                                            
   and a.patno = b.patno                                                           
   and a.meddate = b.meddate                                                       
   and isnull(b.rejtyn , 'N') = 'N'                                            
   and b.meddept = c.meddept                                                       
   and a.misuamt > a.rcpamt                                                        
                                                                                   
 union all                                                                         
                                                                                   
 select b.meddept,                                                                 
        c.deptname,                                                                
        case when left(a.pattype,1) = '5' and left(a.patno,1) <> 'S'then       
             a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1             
             else 0                                                                
        end misuamt1,                                                              
        case when left(a.pattype,1) = '1' and left(a.patno,1) <> 'S'then       
             a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1             
             else 0                                                                
        end misuamt2,                                                              
        case when left(a.pattype,1) = '2' and left(a.patno,1) <> 'S'then       
             a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1             
             else 0                                                                
        end misuamt3,                                                              
        case when left(a.pattype,1) = '4' and left(a.patno,1) <> 'S'then       
             a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1             
             else 0                                                                
        end misuamt4,                                                              
        case when left(a.patno,1) = 'S' then                                     
             a.misuamt + isnull(a.spcmmisuamt,0) - a.rcpamt - cardamt1             
             else 0                                                                
        end misuamt5,                                                              
        isnull(a.spcmisuamt,0)  spcmisuamt,                                        
        a.rcpamt                                                                   
 from acuncmst a, apoejubt b, codeptmt c                                           
 where a.uncdate >= convert(datetime, '2006/02/07 00:00:00')   
   and a.uncdate <= convert(datetime, '2006/02/07 23:59:59')   
   and a.owflag = 'O'                                                            
   and a.patno = b.patno                                                           
   and a.meddate = b.meddate                                                       
   and isnull(b.rejtyn , 'N') = 'N'                                            
   and b.meddept = c.meddept                                                       
 	and a.misuamt > a.rcpamt                                                        
 ) a, codeptmt b                                                                   
 where a.meddept =* b.meddept                                                      
   and b.meddept not in('13', '14', '15', '16','23','GS','99','30')
 group by b.meddept, b.deptname                                                    
 end 
