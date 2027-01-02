Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D07B6606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 07:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lX1L3nTl
Received: by kanga.kvack.org (Postfix)
	id 6AE7A6B05B6; Sat,  2 Jan 2027 02:46:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 65F126B05B7; Sat,  2 Jan 2027 02:46:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54D8A6B05B8; Sat,  2 Jan 2027 02:46:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2048D6B05B6
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 02:46:21 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 99DCA1C3D64
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:46:20 +0000 (UTC)
X-FDA: 85610752920.12.01D7240
Received: from mail-ed1-f65.google.com (mail-ed1-f65.google.com [209.85.208.65])
	by imf31.hostedemail.com (Postfix) with ESMTP id C1F482000F
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:46:18 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lX1L3nTl;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of topalemirfaruk1@gmail.com designates 209.85.208.65 as permitted sender) smtp.mailfrom=topalemirfaruk1@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798875978;
	b=shyybE1lnU6itlbKOzKoJbYIH7mfKQRrTyIRrYOhZ3l9WFV1I632eGYu3s7tVrOgO8OB2T
	gXi2cLjrhwKdXetdr2eAwlhGsWmMaRWh4CaMGTkMHG3kyVrBX1QEVNOGWp/oNHPAgYRXiB
	fULPUvGswbijsJBdaMjMTwFF7OMX6Yk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798875978;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=tCLdepteBih6UDMdV0YnybUGnpv2E+i60CLGM68xe8E=;
	b=sakO2weJBgBbV/GUT/K9CspT4fRio1M6hctmTNTcPTJCGs9kPXUUlQ1JtStppREznvV1Qz
	AleUuXboJmIQoasu3h/m/k5MgQjHVccvsKu4mezkwbVNLN3PWuUyF3XBEJHj5t/5rIeQsD
	pX02IT20gP/5BBebpTiQd+FyA/tGUNU=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lX1L3nTl;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of topalemirfaruk1@gmail.com designates 209.85.208.65 as permitted sender) smtp.mailfrom=topalemirfaruk1@gmail.com
Received: by mail-ed1-f65.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so3291761a12.0
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 23:46:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798875977; cv=none;
        d=google.com; s=arc-20260327;
        b=YUXtlC8JpHH963MVWbr6/sW2usmCDrZPdHcv09egi2K/VqP84DRJU7OUb0D7q2z75f
         ZPGmP/G2fc7GPAaV5iDeHmEtDIy+FqB89B8dyRXmMRHxrRuRNZxGJafl3+djKH9/QbxA
         fUy4T2ZLxflEOx0seKtFRezINFNopAXFpHnmL0CH8S/U60SiVoZCH95gSelHSWnl+1ia
         XrilEsC34Y2fTOalpVSlwq1qLrVB4uHJA/M2rja96OEhkPfrOWNWHyHqRixnEzozycj6
         8jMJNyR2Varr2CGaf3XKq3bisJpCFVuBuFaef1hxtvROqzbriaNQojiK4hc0fWj1mPyM
         HLWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=tCLdepteBih6UDMdV0YnybUGnpv2E+i60CLGM68xe8E=;
        fh=xnX9UJ18rnyYyyha4EggKqMNmgT/1f+95O5xRbBs+Ss=;
        b=g5vJXOXaUaB1dJ5elfVbhy/WFpcTqA6sxKWq9RW5TtQFyHooZL4GTS2rZbh6voMoPC
         UVj547gN0s4WJJeVITUKzL1vGbMX6ue3it73DybtvdQ8Dt4japNiwplyv1/7XJbB0vnw
         5j9Qy1sL13ETGgnZA+pjTIgO/IOScN33O+bgOnjgKKqXWAcPOOF5NjrBWcS8cRiqp3bC
         F/EcMg+ROilHs/vTBBSmh7L6XiNfHxs1ar+X6lbUGskeKxt7W88bjS00cwJg6uYsGx4A
         r+X4ocC5LS2RAa7NDbzLHQVaDNrlp7+iRUhT+nMuGgy8+k7ekWjs7yG1t/BrHnyvVBTF
         5dbA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798875977; x=1799480777; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tCLdepteBih6UDMdV0YnybUGnpv2E+i60CLGM68xe8E=;
        b=lX1L3nTlZcnpcstbcybV3XC43S3kIs19tpMn0c16ZbD0P06ZlTrhd0nYcn5yU7hqe5
         D6/jS/vOGLZD6X3AmCJbdwQEC8hrhMAlMN6xV56D9EcGdsY4VvGkaO3GEyaZtD36L7/b
         1gv9YKtcgx6fhx11BdjyDSf/194q5ioCK2t68Z1balKhT6dBWMbSvINrfd3f/MKRA7Gp
         9659a8n9ZLUVZ/pN3D2SPpY4wYrlaNlKBHHub8pXxF7dO74jiUHM6KGBeld7vROj9Yhh
         m6wmap17tRXt2npWrfjaZJXAvUPux3TFe1FkbI4ZitFC0aaSOVFWhR11cAIrwiCpvGaI
         TRgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875977; x=1799480777;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tCLdepteBih6UDMdV0YnybUGnpv2E+i60CLGM68xe8E=;
        b=bXYUfdNarlME/eKlLwe+GWaqUb/SqAETrT7Iq4sQCZs4md5SzuccGcEAIyW73F80OS
         mMc76awhYuoPZqtSS1f5o6lsI8jz8D00bCQHOXFXpb/eHg9f7OkYf+UPo5BRzH9F0bdE
         R3rIdag/iRYCeDq9lvux/L3V700JyrDqHCtaG50cBGSTn9So0Wq0iG5tcl+COqZp2Ol5
         7j8ofCHblpiDgCE63ocgjnbPyupltgaObehF7QH7yu1vAUIuFCLzhyyqadL/ATbj0Gh8
         4SAwp6E7qOQkFdvEakVEHAB+/3QwPtSZCm2flurXq8ExSpZE8oQzqjyq+DrCki6N0PEe
         DLqw==
X-Forwarded-Encrypted: i=1; AL+hErFmPLeOm5DBY+0uhif501Uuy2vlsx5ri2/tK9vgmPC+BISOsnp9oCWpZfjJ13LpP1fo8On7VQBbOQ==@kvack.org
X-Gm-Message-State: AB4q+uHrp/zpAUZ+5Aa79MH56Sz/j97YgXrqTwcuKZ2dZMxbGzdDm5bA
	k9+ZtQN07SievHrnNrPRLmU9p6FujkVdTchqbUTOeNSBLdWRtA1roNEe5EP0jmqWkaDiYyyCqBZ
	Xbt/BmebGAcHunm+QqH76BXPVPEM9fzg=
X-Gm-Gg: AZFdTZceEzJwPLX5hDlKi9nPI+QTg69FkNw547ZBL3vbj77qFEBKjLtmba1u4cMxGpd
	UbJ10cOHBcptTF+Aeh9wRepfVshaWSe91TwGL2jPY3NMWdIfYY+nYGHZgsJoQwo3Z7QTxi8IevT
	iWCTfF+vBYslLVMq9QKmmwXgPf6dmh/gw1VOHBaTvmp8MywjzIifJ6zILesDZjbUnfCTeCDwYVf
	Hinr8iUVw3Gl5W3Ox6esQqonWTGaWLph9N9Rv+OdYINH3w1nz45YTAcoBE63AYL3UZMsyvRfWRM
	DgXJ9xcIwxEiasF3eCA4UVqrtFd2Rq96E/ogcDfLNJLvA9eGmohL8zrTF/MwtLsRqVEcl/mAQuH
	D6myg9IVXI4J5EccaM1ocYIPTSF6Hti6sgR5o8ALw86CI5hL7Pmw0kZ/6LkX72Sl9u0LISv67vf
	rlRr391nXv9GpVdzFfMOt5ZIOsLQWlUZ3uS/0VlzqiWcJxth3RVd36MBbqJrSXXVv00V+aWgOiL
	jbGpNht7ylgMD9vQhCWBS7X7UA7RCDIEC241K9rKdMvf7aOGV3t5dRMwORk40cKGMUgJM/ap6j5
	MTPXM2yIV62FWntnOEMIR0nzErvOEVY9ZNZZi+kSx2nbUMlIwvohahJHZtGYGjc5Ng==
X-Received: by 2002:a05:6402:50d:b0:6d2:1483:f333 with SMTP id
 4fb4d7f45d1cf-6d265391632mr13249636a12.14.1798875977033; Fri, 01 Jan 2027
 23:46:17 -0800 (PST)
Received: from 313336824172 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 2 Jan 2027 01:46:16 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Date: Sat, 2 Jan 2027 01:46:16 -0600
X-Gm-Features: Aa3M54rigRc2mBHd9llXEID-3BE_vJqxaafFxpXxYEKuQoxq-NSxyLmgrXgONvA
Message-ID: <CAPRA58a1AfmwBwGMWMVSaa1bG+EzUx_QgifXTMgOuK=mJEf-JQ@mail.gmail.com>
Subject: [PATCH] tools/mm/page_owner_sort: NUL-terminate record text before remove_pattern()
To: vbabka@kernel.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
	david@kernel.org
Cc: surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev, 
	ziy@nvidia.com, liam@infradead.org, rppt@kernel.org, aquini@redhat.com, 
	audra@redhat.com, linux-mm@kvack.org
Content-Type: multipart/alternative; boundary="0000000000009b2e060664117312"
X-Rspamd-Queue-Id: C1F482000F
X-Stat-Signature: ppexmf5ti8gzo4ziwhsm14oyozqo9sum
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798875978-797924
X-HE-Meta: U2FsdGVkX1/7umgv9pXJbD785ec9MnM/KgIIGeeeh3tMy10Q9laXpJeUDET+6Ptma+upxIXbCClz3/lBnBywIxP2U+uuvslitJxmNm7j9gHZxGjw9MGotJHflrs4Ts+JV6TBtLYnHp3shtlgoxbkCXMgWC/3GG4jOKs/PLuscIE5nw0Gzb8gODmrsgrm0ZDmEcMOxJMPKyh1ZfGoP/YwYJISZgPFBiEdTutOFGBpBbwtYAG7BpxxX3D3TNJdW14prdhy6WJMQP8gdInBvZt9hqwnGNAic6RnFIiarUa+fCOaUVGPp21aeFj8nfjE17GEthD5k7PX8l5Ag0Of5h944cd+RTctJqQkHsl1Ynop/zN72kni+qnkhEMMNlPlB4cZDNLF8r8xYagE/qntCK0TMvBI4Pg86I6tUeuqE3hn4PwxvUvPFq1HFa38/YPHwbCRwtPwv3xMTehYrc3nJK3LGmijb7wFzYIOyWfEoBBNBbO0YG1X+9oGTGaf8smqXIhnoJyGw6fLsWQsS5OlXlUQEJtEyniZN9BJEQqdzYF6x7zoZuQfO+a77Uoqf2JCswIdI6klFKVe+hjBiXD7lh3fvATH4uy5KnGnrxn9eorqiq3XEJWhkPwIoNsaAKkyzFQ2Yz7BnzOk5k+NFH2B2IClvIpdkzAyfaeNa76KesFTUlWBitelqj0n2St3h7QxCiAS9tukQ73uG/n5QWPcM3Vf5gzrUc1wvs0BA5ACCAhTAzRwOwYyjc/qYY5tibO6Z8SJJMaNauwgoFoLfuOYhBU5IwOnkCMG/mzOO9SS1R/nfoaAWLS0yrLTcHE9+w+K3NGiKNFqxZbYWuMHTDtnORkpmpxDaRVv21E/SwFfgDeYwTb71tKsFL6vkUjPL56ogoBLvXPWQF3sDzGICvksfWW0nFdy4iGs3t0Zlw1OD1bV8XEGsY6t6fLzZFz4J14PMw/oqUHadQ60uQYib8QgFNq
 HGgkPVkx
 zzhxN/B4TBHUIXT5Z9Qs6ZUIeB2Rx7TRXFgfq//LVeqBkATC5NTIsxpkN5PU4LeVDWkUK8LADdVujceKHGQjHWSG7dZF8DrK5YrAT2/AXrpqZ4N/ayUm29fKL7O+AXUkfEDb2fNBHNhbp/SkJpKSeGuB/F4OAYohYrpC6GD7PnWvfPk1zMe/tOhsIG8BX9WUs12PV5ZF02eR8JCQeeIQliJMmulNcatXCeiKaShfFDnNzPRI4NSMbnoWybn2CqRBjPK2WeQBBI3D6fUyKxvnhoiipt4UHbE8CmdHQTM8Rv4bBIjhQborTYAekd/o+3I2bR/ilNWtfg/jWdeuJ7MNecOtYvAPFtAT+Zh4bJZyvfLQfHmnzjd5oNpqXZAx6cEx0bRZDn2hqUncNq6K2yfymWcXimtatLYT5cbwn6bei1jqtKOCJUMbqMGknpj6F45tDAZCFxQBY3kOdShz54hIOCSi2V+H0vO0gydvpC3SEzkVo0lNtozca8DY2PxQAy1aMWZdD0a8qprD4UQ1SiRujQsx0YFOTaJVI54peDRCsCgaSTOloGKnML2hj1X2WFCnzAJ/Yj6SUIJPUDnQYPhU3rLSVTDrSPQs03pPiLCcmXAEg+XqncWmuDa2m6yEA7GF+QWexXlpoJvePckTWWTlG1xYJl2I/47RmKolWVB3MBRiUfoc9DtBuqjtizaz5tA8r0kaqfxS4+6soBtLZo1hKPxWquhNT7p94uaGQfm+3PJau/8l64qmDBs7CAem9j+/zVcz47Bkg6KwQP5uAS7Kq4ylNDc06j7h0OBfJsRywTU2llPSbXrc4rSRPZC1he8M1rvSrTaTe1rioLyYYGucxPNnCAFIHkOl6Dca+kfkWcMggKGSAiwbqaN3jJmGXcL5hY/i1yx2kD7ehAe8tjYLqMMtsJg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000009b2e060664117312
Content-Type: text/plain; charset="UTF-8"

add_list() copies each page_owner record into list[list_size].txt with
memcpy(), but only writes the terminating NUL after the optional call to
remove_pattern(). remove_pattern() passes that buffer to regexec(),
which expects a NUL-terminated string and therefore reads past the end
of the allocation.

This happens on ordinary page_owner input whenever the sort is not by
allocation time, because the timestamp is stripped in that case. With
AddressSanitizer, a normal record fails like this:

ERROR: AddressSanitizer: heap-buffer-overflow
READ of size 248
#0 in regexec
#1 in remove_pattern tools/mm/page_owner_sort.c:251
#2 in add_list tools/mm/page_owner_sort.c:597

0x... is located 0 bytes after 247-byte region

The allocation is already len + 1 bytes, so terminate the copy before
calling remove_pattern(). The later assignment of the terminator is
kept, because remove_pattern() may shorten the record.

Fixes: 63a150623a2b ("tools/mm: filter out timestamps for correct
collation")
Signed-off-by: Emir Faruk Topal <topalemirfaruk1@gmail.com>
---
tools/mm/page_owner_sort.c | 1 +
1 file changed, 1 insertion(+)

diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
index 89e59bcba..ff64315d0 100644
--- a/tools/mm/page_owner_sort.c
+++ b/tools/mm/page_owner_sort.c
@@ -593,6 +593,7 @@ static bool add_list(char *buf, int len, char *ext_buf)
return false;
}
memcpy(list[list_size].txt, buf, len);
+ list[list_size].txt[len] = 0;
if (sc.cmps[0] != compare_ts) {
len = remove_pattern(&ts_nsec_pattern, list[list_size].txt, len);
}
-- 
2.47.3

--0000000000009b2e060664117312
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">add_list() copies each page_owner record into list[list_s=
ize].txt with<br>memcpy(), but only writes the terminating NUL after the op=
tional call to<br>remove_pattern().  remove_pattern() passes that buffer to=
 regexec(),<br>which expects a NUL-terminated string and therefore reads pa=
st the end<br>of the allocation.<br><br>This happens on ordinary page_owner=
 input whenever the sort is not by<br>allocation time, because the timestam=
p is stripped in that case.  With<br>AddressSanitizer, a normal record fail=
s like this:<br><br>  ERROR: AddressSanitizer: heap-buffer-overflow<br>  RE=
AD of size 248<br>      #0 in regexec<br>      #1 in remove_pattern tools/m=
m/page_owner_sort.c:251<br>      #2 in add_list tools/mm/page_owner_sort.c:=
597<br><br>  0x... is located 0 bytes after 247-byte region<br><br>The allo=
cation is already len + 1 bytes, so terminate the copy before<br>calling re=
move_pattern().  The later assignment of the terminator is<br>kept, because=
 remove_pattern() may shorten the record.<br><br>Fixes: 63a150623a2b (&quot=
;tools/mm: filter out timestamps for correct collation&quot;)<br>Signed-off=
-by: Emir Faruk Topal &lt;<a href=3D"mailto:topalemirfaruk1@gmail.com">topa=
lemirfaruk1@gmail.com</a>&gt;<br>---<br> tools/mm/page_owner_sort.c | 1 +<b=
r> 1 file changed, 1 insertion(+)<br><br>diff --git a/tools/mm/page_owner_s=
ort.c b/tools/mm/page_owner_sort.c<br>index 89e59bcba..ff64315d0 100644<br>=
--- a/tools/mm/page_owner_sort.c<br>+++ b/tools/mm/page_owner_sort.c<br>@@ =
-593,6 +593,7 @@ static bool add_list(char *buf, int len, char *ext_buf)<br=
> 		return false;<br> 	}<br> 	memcpy(list[list_size].txt, buf, len);<br>+	l=
ist[list_size].txt[len] =3D 0;<br> 	if (sc.cmps[0] !=3D compare_ts) {<br> 	=
	len =3D remove_pattern(&amp;ts_nsec_pattern, list[list_size].txt, len);<br=
> 	}<br>-- <br>2.47.3<br><br></div>

--0000000000009b2e060664117312--

