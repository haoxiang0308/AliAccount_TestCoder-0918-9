using UnityEngine;

public class xFZuRFJruF : MonoBehaviour
{
    public float speed = 5.0f; // Speed of movement
    
    void Update()
    {
        // Move the object forward along its z-axis
        transform.Translate(Vector3.forward * speed * Time.deltaTime);
    }
}