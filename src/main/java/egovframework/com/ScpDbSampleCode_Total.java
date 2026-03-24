package egovframework.com;

import com.penta.scpdb.*;

public class ScpDbSampleCode_Total {
	

//  public static void main(String[] args) {
	public void otherMethod() {
		
    try {
//      byte[] byteInput = { (byte)0xED, (byte)0x99, (byte)0x8D, (byte)0xEA, (byte)0xB8, (byte)0xB8, (byte)0xEB, (byte)0x8F, (byte)0x99, 0x2D, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37 };
//      String strInputPlain = new String(byteInput, "UTF-8"); 
      String strInputPlain = "dyddl7609@gmail.com";
      // by6NnPhboKDgHWHWe75GyTZf4B3Q3OAKYRu8ALRXx0E=
//      System.out.println("010-2857-7674".replace("-", ""));  // ""
//      System.out.println(strInputPlain.length());
      String strEnc = "";
      String strDec = "";
      String outContext = "";

    //라이브러리 초기화 하는 작업

      int ret ;  // 값이 0이 나와야 성공     
      
      String iniFilePath = "C:\\scp\\scpdb_agent.ini"; //로컬서버
      //String iniFilePath = "/scp/scpdb_agent.ini"; //개발서버
          
      ScpDbAgent agt = new ScpDbAgent();

      //라이브러리 초기화 하는 작업

      /*****************************************************************************/
//      System.out.println(iniFilePath);
//      System.out.println(strInputPlain);
      strEnc = agt.ScpEncStr( iniFilePath, "KEY1", strInputPlain ); //암호화
      
//      System.out.println("[java] ScpEncStr : " + strEnc);
//      strDec = agt.ScpDecStr( iniFilePath, "KEY1", strEnc);  //복호화
//      System.out.println("[java] ScpDecStr : " + strDec);
//      strEnc = agt.ScpEncB64( iniFilePath, "KEY1", strInputPlain );
//      System.out.println("[java] ScpEncB64 : " + strEnc);
//      strDec = agt.ScpDecB64( iniFilePath, "KEY1", strEnc);
//      System.out.println("[java] ScpDecB64 : " + strDec);
      /*
      strEnc = agt.ScpEncRRNB64( iniFilePath, "KEY1", strInputPlain );
      System.out.println("[java] ScpEncRRNB64 : " + strEnc);
      strDec = agt.ScpDecB64( iniFilePath, "KEY1", strEnc);
      System.out.println("[java] ScpDecB64 : " + strDec);      
      */
      
      /* DAMO SCP API 
         HASH function
         HASH Algorithm ID :
         SHA1 = 70
         SHA256 = 71
         SHA384 = 72
         SHA512 = 73
         HAS160 = 74
         MD5 = 75  
      */ 
      
//      strEnc = agt.ScpHashStr( iniFilePath, 71, strInputPlain );
//      System.out.println("[java] ScpHashStr String : " + strEnc);
//      strEnc = agt.ScpHashB64( iniFilePath, 71, strInputPlain );
//      System.out.println("[java] ScpHashB64 String : " + strEnc);
        
     
      /*****************************************************************************/

//      strEnc = agt.ScpEncStr( iniFilePath, "KEY1", strInputPlain, "EUC-KR" );
//      System.out.println("[java] ScpEncStr EUC-KR : " + strEnc);
//      strDec = agt.ScpDecStr( iniFilePath, "KEY1", strEnc, "EUC-KR");
//      System.out.println("[java] ScpDecStr EUC-KR : " + strDec);
//      strEnc = agt.ScpEncB64( iniFilePath, "KEY1", strInputPlain, "EUC-KR");
//      System.out.println("[java] ScpEncB64 EUC-KR : " + strEnc);
//      strDec = agt.ScpDecB64( iniFilePath, "KEY1", strEnc, "EUC-KR");
//      System.out.println("[java] ScpDecB64 EUC-KR : " + strDec);
      /*
      strEnc = agt.ScpEncRRNB64( iniFilePath, "KEY1", strInputPlain, "EUC-KR");
      System.out.println("[java] ScpEncRRNB64 EUC-KR : " + strEnc);
      strDec = agt.ScpDecB64( iniFilePath, "KEY1", strEnc, "EUC-KR");
      System.out.println("[java] ScpDecB64 EUC-KR : " + strDec);
      */
      
//      strEnc = agt.ScpHashStr( iniFilePath, 71, strInputPlain, "EUC-KR" );
//      System.out.println("[java] ScpHashStr EUC-KR : " + strEnc);
//      strEnc = agt.ScpHashB64( iniFilePath, 71, strInputPlain, "EUC-KR" );
//      System.out.println("[java] ScpHashB64 EUC-KR : " + strEnc);
      
      /*****************************************************************************/


//      strEnc = agt.ScpEncStr( iniFilePath, "KEY1", strInputPlain, "UTF-8" );
//      System.out.println("[java] ScpEncStr UTF-8 : " + strEnc);
//      strDec = agt.ScpDecStr( iniFilePath, "KEY1", strEnc, "UTF-8");
//      System.out.println("[java] ScpDecStr UTF-8 : " + strDec);
      strEnc = agt.ScpEncB64( iniFilePath, "KEY1", strInputPlain, "UTF-8");
//      System.out.println("[java] ScpEncB64 UTF-8 : " + strEnc);
      
      strDec = agt.ScpDecB64( iniFilePath, "KEY1", strEnc, "UTF-8");
//      System.out.println("[java] ScpDecB64 UTF-8 : " + strDec);
      
      //S70sJDZj91msMDi53jWiGw==@uoQeo87xCeKhNW9cct1beg==
      strDec = agt.ScpDecB64( iniFilePath, "KEY1", "XIyRd+m6VZATTazzOdv6fA==", "UTF-8");
//      System.out.println("[java] ScpDecB64 UTF-8 : " + strDec);
      
      /*
      strEnc = agt.ScpEncRRNB64( iniFilePath, "KEY1", strInputPlain, "UTF-8");
      System.out.println("[java] ScpEncRRNB64 UTF-8 : " + strEnc);
      strDec = agt.ScpDecB64( iniFilePath, "KEY1", strEnc, "UTF-8");
      System.out.println("[java] ScpDecB64 UTF-8 : " + strDec);
      */
      
//      strEnc = agt.ScpHashStr( iniFilePath, 71, strInputPlain, "UTF-8" );
//      System.out.println("[java] ScpHashStr UTF-8 : " + strEnc);
//      strEnc = agt.ScpHashB64( iniFilePath, 71, strInputPlain, "UTF-8" );
//      System.out.println("[java] ScpHashB64 UTF-8 : " + strEnc);
            
      /*****************************************************************************/


//      byte[] enc = null;
//      byte[] dec = null;
//      enc = agt.ScpEncStr(iniFilePath, "KEY1", strInputPlain.getBytes("UTF-8"));
//      strEnc = new String(enc);
//      System.out.println("[Java] ScpEncStr Byte UTF-8 : " + strEnc);
//      dec = agt.ScpDecStr(iniFilePath, "KEY1", enc);
//      strDec = new String(dec, "UTF-8");
//      System.out.println("[Java] ScpDecStr Byte UTF-8 : " + strDec);
//      enc = agt.ScpEncB64(iniFilePath, "KEY1", strInputPlain.getBytes("UTF-8"));
//      strEnc = new String(enc);
//      System.out.println("[Java] ScpEncB64 Byte UTF-8 : " + strEnc);
//      dec = agt.ScpDecB64(iniFilePath, "KEY1", enc);
//      strDec = new String(dec, "UTF-8");
//      System.out.println("[Java] ScpDecB64 Byte UTF-8 : " + strDec);
//      
//      enc = agt.ScpHashStr(iniFilePath, 71, strInputPlain.getBytes("UTF-8"));
//      strEnc = new String(enc);
//      System.out.println("[Java] ScpHashStr Byte UTF-8 : " + strEnc);
//      enc = agt.ScpHashB64(iniFilePath, 71, strInputPlain.getBytes("UTF-8"));
//      strEnc = new String(enc);
//      System.out.println("[Java] ScpHashB64 Byte UTF-8 : " + strEnc);
      
 
          
    }
    catch (ScpDbAgentException e1) {
//    	System.out.println("e1 === "+e1);
    }
    catch (Exception e) {
//    	System.out.println("e === "+e);
//      e.printStackTrace();      
    }
  }
}

