export const ContactInfo = ({ contact }: { contact: any }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Contact Information</h3>
      <div className="space-y-3">
        <div><span className="text-gray-600">Phone:</span> <span className="ml-2">{contact.phone}</span></div>
        <div><span className="text-gray-600">Email:</span> <span className="ml-2">{contact.email}</span></div>
        <div><span className="text-gray-600">Address:</span> <span className="ml-2">{contact.address}</span></div>
        <div><span className="text-gray-600">Preferred Contact:</span> <span className="ml-2">{contact.preferred}</span></div>
      </div>
    </div>
  );
};
