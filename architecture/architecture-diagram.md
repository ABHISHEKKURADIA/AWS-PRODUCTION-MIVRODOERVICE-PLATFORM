

#Traffic Flow

Internet User 
    -> my-IGW 
        -> 10.0.0.0/24 (or) 10.0.3.0/24
            -> ALB Public Security Group 
                -> App Private Security Group
                    -> Port 3000


```mermaid
