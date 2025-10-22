import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';

class SslPinning {
  final List<String> _pinnedCertificates = [];
  
  // Add a certificate hash to the trusted list
  void addCertificateHash(String hash) {
    if (!_pinnedCertificates.contains(hash)) {
      _pinnedCertificates.add(hash);
    }
  }

  // Remove a certificate hash from the trusted list
  void removeCertificateHash(String hash) {
    _pinnedCertificates.remove(hash);
  }

  // Verify if a certificate is trusted
  bool isValidCertificate(X509Certificate certificate) {
    final certHash = _calculateSHA256(certificate.pem);
    return _pinnedCertificates.contains(certHash);
  }

  // Calculate SHA-256 hash of a certificate
  String _calculateSHA256(String certificatePem) {
    final bytes = utf8.encode(certificatePem);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  // Get the list of trusted certificate hashes
  List<String> get trustedCertificates => List.unmodifiable(_pinnedCertificates);

  // Clear all trusted certificates
  void clearTrustedCertificates() {
    _pinnedCertificates.clear();
  }

  // Load predefined certificates (should be called during initialization)
  void loadPredefinedCertificates() {
    // Add your predefined certificate hashes here
    // Example:
    // addCertificateHash('your-certificate-hash-here');
  }

  // Verify certificate chain
  bool verifyCertificateChain(List<X509Certificate> chain) {
    if (chain.isEmpty) return false;
    
    // Verify each certificate in the chain
    for (final cert in chain) {
      if (!isValidCertificate(cert)) {
        return false;
      }
    }
    
    return true;
  }
} 
