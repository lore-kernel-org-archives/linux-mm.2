Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61F0E606A330
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 01:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nNFJutgw
Received: by kanga.kvack.org (Postfix)
	id 777C86B05B6; Thu, 10 Dec 2026 20:24:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 74F356B05B7; Thu, 10 Dec 2026 20:24:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 665586B05B8; Thu, 10 Dec 2026 20:24:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3F48A6B05B6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:24:51 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 22036C08E7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:24:47 +0000 (UTC)
X-FDA: 85529957814.05.97C101A
Received: from mta1.migadu.com (out-145.mta1.migadu.com [95.215.58.145])
	by imf07.hostedemail.com (Postfix) with ESMTP id 12B544000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:24:44 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=nNFJutgw;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.145 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796952285;
	b=3gW3jEvqaVrnR1elSCMb9u5Y3ueMcDPtPr1YqNgAA8vtIy9LwJBX8oXhTse2wlocDfyTl9
	fNVgtXMt3M0yQVvOyNtknlwmZP6egg47by6NKKXEtj22jY9nMxgaGLCWTOsNpbvvedMenl
	YrdKvw2cuO5yIF1Aqofo9nuU6OoRLfw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796952285;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9CmWi+6rHkRlDwzaTGpF9DF7c8lqXtFFR3pFpB3xhuo=;
	b=VEyRslt7xfHw4qxYr+7McTL44DqQ6gI1CzZnCDJfVqyFxebtJNvpvsnmKP/ttVG7NlSMav
	m0ymk5nuGMpwpqnDbYHu2FxwJYBjFeQYM0saMZQzESbS6d6jjtumB4fduKmBbeItWIBbiT
	1HCT73jSo0qDozLQ13QbkqZJBfu91wU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=nNFJutgw;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.145 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=qI7jieoYqrwYIl/s3i+4UpSKcS+g8SQs3Lh/CRek8NM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796952283; v=1; x=1797557083;
 b=nNFJutgwGwksjKgC39MfxYljFwyW6WHux+zZlT6gLAuF8t7390Y+qIqhC51SfMTJ07WjDtC5
 PT8Q3ltwZ8a/ibu9Tl6VthVtNH3baw+ArAo+EChxDZNNVMimLOYhjpJQ/Qdww2yyn1OfYS0Uy5F
 kw6PSYucwtzBOCSDBNUgscHc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 9ef78f410c20fa8f;
	Fri, 11 Dec 2026 01:24:43 +0000
X-Mizu-Trace-ID: 9ef78f410c20fa8f
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Fri, 11 Dec 2026 09:24:00 +0800
Subject: [PATCH v2 2/4] selftests: cgroup: stop sending uninitialized stack
 memory in tcp_server()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-for-selftests-cgroup-v2-2-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
In-Reply-To: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@linux.vnet.ibm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Haifeng Xu <haifeng.xu@shopee.com>
Cc: hongfu.li@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796952262; l=1269;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=ceucLRLCz1ATRnTdnYiQs9V5Im6aUBzKZEcUstNPXV8=;
 b=PIezs58+OIPcJOa7EXYNlO6iLdUi6gm+Sfqqj0EUxNGADFOqzKc934uPDSPsNLeodip2WEH/a
 VjExTQjCcr4Bm4t0ZkhMK+kNa8D7ZX2IZH6oCPi6j+R8sJUBoF8ui8V
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 12B544000E
X-Stat-Signature: 4id5d36d9wxmt7z5rtspkp4jgcdkwk6r
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796952284-744384
X-HE-Meta: U2FsdGVkX19Ek8ihmaJNGVNC6W2JtAo2tBn2wwEKfbyaZ18Hy4CKWZpqMQLSr7M0T5poUJIDQt9q/2BnhB/00A6FM9ZMEQ1X156PwVXbvi4V6V2gcDFr4+KHnX6uNSF2nLdqfrHM0jW09JabEzJPMr2o5c0pox+VcT2XpbrcwlXrJynDZM9FvT+VOowM1wEjtvlDZXXIAvf4yFHvB2iMrvsy8ogkGBbb+trUQB6EULJ8FpbnkzYXpo5Ejc+m0eIbogGBghHi59UD0ojunJoDYf1TkVXe7m3KT5Xx5+Wa37SfURSyAd1qVk+s+6qD2qT8qP6fZ5p0T4Ua7Wt7LKBCEMooHw4j+Sla6wxB1vp+sW5CZ768iRZsnfIRjcFuGqrvMRI2QD2GXLxDVSRqhZeASCjqioM1jMCQplIu6+Ek57FE/z2ME4jVMQ/3iAQZSCIeenI+9zWAdP2v+IntD3o/HTJo+bkvu40UGMiSzrTVOhC5W6kzbOBz6FPzGmrFHiLTL0/EYGLTDBf7fROeBcfOsB5NPMoOwQwl7L5snSxMDOlqYu0Ve1SB3IN8DYWVvN3J+1fBlkzFM+mwvgXC0NI7REMOgn9Tg4jDjt5DJPFOBCcvfQqOloRutdvEaJsrjy14VG8vDbSmKcxOB0qFBPSEoZrQJKb3RlBwcq7TL44PkuWmWOEOxc31RsV/OZ7Sm7kg0UzwmOtPAHjN3sAdn2uk2tIPZCky9mzCSTYty1vreL6P13dmvywXHrNI1OMyts2nmLaoR6ptFzVTWKc6H04Aa7V5xK5rDaWSTElqi/e+WytNrIFOnvnxDs0r+CI6RE/gxyVYUVyvL6Px6LrOfx3Q2ucnQ3FibAu4yDwBPl4aw0K0FZzGK3G3i6gcRAS5jQBpAn08Op9dIzdOR3Rhd3tKgRWkl9DLG01OC0xl3G81xRCn7zzldgBBjD1ns7WKQCH+XY8VPDRpaNgZ0zBtTIC
 TwZ+PwAI
 gQUaHeYnKM4b18+R7iPW3cRy01GJD0thJiCOyibgiwUvi1kjvyXbMXQ2YBZH+84PjEeGJjtD0AflGx0jz6g/ZokOL4JM0XnL0a7d852T4sR/x3vpSDDf7xC0gim7WVa6qbbkhKkdTp+MKzO43zZ7pn1DsrRVdRnePYRhGi/z9WHPShG21KjfwoONt1bG7XyhKyZDNXGLAjfPzeVr2UOQdvXcjeEVTOqClOrExNkjSuNJPLcxfXyv7XGzIOOsYFhxivRyLmNYuc+MuVC5uHVzlSLSDnf3C2ITccEJxDPe6Gz6h5FtIaaBsT2nIdr7ZVtLg62tjkKrxSPDwpGloKPWI7jW8pvSkYp3duwUuIBIbj+uROiOcDE0cvi7MyLC57tE6Y6KnLWEJ5+LCCC6zsFOWCUNgZdtMUtSx3SiJr0eqLyZWuwVbb3vg2E42IccO7yg23sjnilG5lvz9dkY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

tcp_server() declares a 1 MiB stack buffer inside its write loop and
hands it to write() without initializing it. tcp_client() throws the
received data away, but write() still copies the whole buffer to the
socket, so whatever the process left on its stack is sent to the peer,
and Valgrind reports the write() as using uninitialized memory.

The payload is irrelevant; use a zero filled buffer instead, which also
moves the 1 MiB buffer out of the function's stack frame.

Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index e91bd6f452a1..639aaac03948 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1315,7 +1315,7 @@ static int tcp_server(const char *cgroup, void *arg)
 
 	ret = -1;
 	for (;;) {
-		uint8_t buf[0x100000];
+		static uint8_t buf[0x100000];
 
 		if (write(client_sk, buf, sizeof(buf)) <= 0) {
 			if (errno == ECONNRESET)

-- 
2.54.0


