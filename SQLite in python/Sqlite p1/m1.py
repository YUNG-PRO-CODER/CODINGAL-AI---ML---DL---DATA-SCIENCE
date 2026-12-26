while True:    
    try:    
        choice = int(input("Mention the type of given database 1-(relational database) or 2-(non - relational database) 3-(Exit) >> "))
            
        if choice == 2:    
            print("You are correct well done!!")
        
        elif choice == 3:
            break
                
        else:    
            print("You are wrong :( ") 
                
    except ValueError:    
        print("try again")