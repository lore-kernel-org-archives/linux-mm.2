Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CC49606A686
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=U5yXVVld
Received: by kanga.kvack.org (Postfix)
	id 678E36B05B0; Tue,  8 Dec 2026 21:59:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6027A6B05B1; Tue,  8 Dec 2026 21:59:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4CA5C6B05B2; Tue,  8 Dec 2026 21:59:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1E9AA6B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:59:51 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 89FCC1601E0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:59:50 +0000 (UTC)
X-FDA: 85522939740.12.2160E28
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	by imf30.hostedemail.com (Postfix) with ESMTP id B6C6B80007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:59:48 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=U5yXVVld;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796785188;
	b=wVsMHGG9QM0rlkCCpdW7mUYGW8YPkOvCTgIyF42dWpBDVxiu4iecknOe2k+RjwuJrbM0f0
	MisYPyRI5RLst5pk7SZerICq6p/SuiakIz9/UXmNpK0XurThO2MxDDeDeTb6etkup0W+eH
	1JW5ksZjoSpua2qnmpqWC5RwsvN4UX4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796785188;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=SQYyGFXzCm7IwypWmUWoElA3I6944ee/CVOl38/qyDQ=;
	b=c2Lp4Ps4FI8/6Slv0UAb2+pQmqKaJhEuSK32MfEiKBUnsbob8msZwRFy11oz5YeyT6Hdnm
	BTW0AiX99hyQHqArbDxjrLRJrwR0g9imCBhCUEehkD/LH/joNa7ZuD7UT4ZOSqzpciCp5Z
	E5lu+O9Ow3AhZilytkslUntHYfusnFk=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=U5yXVVld;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db8985419so604632d50.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 18:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796785188; x=1797389988; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SQYyGFXzCm7IwypWmUWoElA3I6944ee/CVOl38/qyDQ=;
        b=U5yXVVlduOTod3fSNlI9eTOMD+q7DTDu8cfMYrLR2/aJe1UUEHaAs6R8JQ83fWEl0Y
         oHqBKXp0ibA2YHzNfiZ17B/9dYzApiONREHZ877mR3x9in84muTNqQfUZFipE8tX4HFv
         8LvyhCapJl6QzSzGxUhIYz8S4QSW5KuNdAZfk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785188; x=1797389988;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SQYyGFXzCm7IwypWmUWoElA3I6944ee/CVOl38/qyDQ=;
        b=nCkfBNqHiLUJ0EFd5E6sFwFi10s5Katk8d6KYp8MXRfoZt1gcZEmCldTRBadP8/XA5
         byWit2rqFcBe8xdW1lzPM0XLIEl2fZ5bRu+i9vAnRRWSbK2V6ZiKajZdqwojUXRxi7e+
         a6mCfdsuwl60zQQbD+Yl7ciU3G2nUSJqC8r/9XQQgptYLFrB6sdpTW07GWrgXN7D/uqA
         y1eRB2hwZR52L7FS5vVMvlUjdJZH9n2o9E5gWZqSSc7LrOuhWunE+ZkIuo/wS/PCHG0l
         UhZUupek1UtPY22bIkBzF+91VMlWeoJhYZkayhJoOdYLc3CqWz+PVMl5cQmRRiGugGeo
         pXSw==
X-Forwarded-Encrypted: i=1; AL+hErGOAcWZPgOajHPROdzE/+QHinNpnc+2yy2/O1q6C04/lf2kGdfxe/nNMwZgsMCyUGCSqmMaj7CBYQ==@kvack.org
X-Gm-Message-State: AB4q+uFqoNo+Nvu2RMfSCxpkmknstBUQ++/Ek9R+CR4vrk7PvvXlyjRP
	xqSUkc/7AVY5mbBixuawlRwIhHp2TgEo/k28N3gUxuVltXFRKuCpUF/45Y/fgRACCBw=
X-Gm-Gg: AZFdTZchBJwN9St21aH+A8cCyBQsj0m6n3Hf7Vs/UWoFVLvl6d65Vzi6kf2NjPQP3eG
	4Zwa1YT8t/0WPrR8/45bvj/46vGn7Z0K2UQougHprKsPUl0nSgwRyVGuy86BaRSAbTJpPQ2bi7z
	ZNngVbzrgaS7brm/2uGgKyV/2Vfu10FPG9u5PJx1StMTl/RUyiyNMMlsKNrPo4Ck2VLTmVOFnDU
	Zz/ixIQeQXk3MsdHzrKXZxTEClnGSIecyu57DI0lH8BID1lTcDMR3ToOwaYnwFZftLI7ywQ5Saa
	tfMizL2l56Rxef13TQNF71XBqFd6tjW+HOpItPiqle1KAIKmYHfYped0uecP9szjohrr/P0sE49
	mIVc582GgF15XhS3D2XqMkjwkzpmQEdi4p+2Yu3SXiyK7dp9K/A64fwzRglmhXrPbCOsmSpYfn4
	O9eIW8m5oKLp6YNvooClwYVLyPllJLy+DVsKIMvs3rY315EkmEChiUSQadreyMMgciZ9KyECrwB
	80pJQfWQq5b5ny2FV8eQo44w9G5o2ptnLYfKBOmAPmswajZkvPKQKz2Lc9JQXIseAVNR8E3EYMK
	cFxqaOvN2uQKv7VfvwJixnzmqASKg2tbeH8cwFJNFaLGDj7AwOnyJU8FiOqZ5HzMLAVJyVSNVos
	yoAPkmro6k5hTGZ4/leLwcavrGf7NtASUMWZ0yTAxALNfIPBxdR+gdmQZ6TqU1xnHkVUUEkMtg0
	5mT9xfcudpaRbIL5oUkhsDBWCw4HsgN5S4l9YiR6QdoY5O1QkehdQuNjELI4VBFx+sVvaIefACP
	oGp54XjkrpdP81Pu1M=
X-Received: by 2002:a05:690e:1389:b0:67d:ae4c:1124 with SMTP id 956f58d0204a3-6802d929a2amr617983d50.7.1796785187665;
        Tue, 08 Dec 2026 18:59:47 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c369eb4sm745046d50.1.2026.12.08.18.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:59:46 -0800 (PST)
Date: Tue, 08 Dec 2026 21:59:44 -0500
Message-ID: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] mm/memtest: don't overwrite KHO preserved memory
To: Jonathan Corbet <corbet@lwn.net>,
    Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pratyush Yadav <pratyush@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    kexec@lists.infradead.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: ygpzey34r4mq74x7d84m1d5w14ekxchi
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B6C6B80007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796785188-148065
X-HE-Meta: U2FsdGVkX18gnJnE3nreOkK00nWic6Y+MF7DYxbcNxBtPWrx41avDFahnxkYUvnNqZjDYVBnokmZMSp5yn2W8RTtgxvaSNEeQ1biMYoLU08IbrINJmm7ru5NLyHruJzL0yNPUp6WcZoIhUYMzUyXQXpuOCocquJdfzn8wCjXSZaLdLivMMwhalNTwzWS8U43a61OuKQP7X7Mwvl/LbNepmsSyZklDOa96H9J98iap86U+gWaAlXPiHG109OF9oXLPmIt7cIWvm5h4Cqzj2iSKxx04lzcDT3yG+HTx7D95oYg1waEXa/FZcL2g0C2OL5bmvmdbW9D+iuQRyfI0IVtgpqSqnACe76QbVfq7FcMF3oODexpTa8fHHSKkipGe4IoYXjIii677hlkiqAyrCT8fHL2tyuHmxEP+BpfBdm5BVIfx+XZMNjsxGp5x8dr3x8SaIgEKQq3f5CRxS/+ZNhc9J6GryFUyuQTsE+GeTVhUkxmYwVtRtXopu027V3ccy3KUu3awdczyZwXAEBS0wuHH6nd74FTiVO3+tHY/4Xk1AUbVr+wF86LbiWVj/0My3RnEXm9rgbrGXiAHgin0RXGXyopue4Uz6nsuEba1QHP9xpfRJfoIbVlQjDKF02D2K0lz7uJcN//1QRwKYhH7lEeF+YU+RMzIzW2prbzSBYV6el8TxvcPNuW9BA2y/+WvGpZFjn+j6CNxjKSAv1znk0ns5/UwIzXVynXF0OOJClnNytGf+P1o9zTavsJyC90Ommm5tXZ6XQbHdV0+3LPnUtLeUHTJNum82DPC2YFKP69L47sQDEmuOWE4H2+FhR96qBH3hAlvFVoOgmuJSzjd+RqrEu8CEIZwQBYzCOVK8K0046nkBNHIefefKKTAwpudKsrbeXISFzvCfSsm7K4mxq+SGEsFlP5Rwvg/G7Tm9/0P2PQ9J3akSiYCd0jfUst1dxWSJdBZOaWI4ky+l1YL4T
 kXeRpWjV
 lOBqiUPH0mVhrh3xptCDZTLuAnt/3J5l2JNj46uXyDEZIYMauJbtXV8H5OwFl3/3QAtGqmOhemxS00JR0chXJ6mvbr8PJMgcrRd9wEOPDpec9rrBR4WIxsoLpp9M8ke2uakR5QpiKhkV4kB8mPp/VqTQuQ12GLNUHqzUcI0vCfE2+VBpVZLabpKr6aw+NcIshB4iCJ2cGMR5O8+cvZwaNhn0HMcXBPnm8UuSyiz26R8GR3pabT2qWTYoMaHuGLjuFtAyTVBa/BMjrQFTsnCx3vLhmZ40XYiWG4M2EOOkRGfvSG8VL8SlONeafZbKjIEVV34b7KD+Rz5aSSf4M7sm3hdY5j3phHdXJNX3FUry4hpt71ST74EI0C9yWYyo9By1n6Jx28i9alqHouW4hHFQjKRSwzTlqejoPRpCGQw+jnjeLCoPg7pojBjWuRT9h71hEFwsttLI2gPivKwISrPoBiHUA3aie4dQLnZTRhj/I2T5QIJbyTU4H4jnYvTS58QaxQvNVB8cvgz9uit9hBDTePK45w6E3YTYmRw2jqesk/rLvB95IieskYmEi9iP8PVVMkEl9Rf8HmSfXiRiEJZSjNFdzRlenAtz969weuuArOlpFi9hqqBcVcHrQcarBqE5iaJWrn/c4GXk/G87h9ZiPdtd4xCVk0AqLfEXqn0sDGL7RjiJseMmCraHlwg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

early_memtest() writes its patterns over the free ranges in memblock.
After a KHO kexec that isn't safe, because the memory that the previous
kernel preserved is not reserved in memblock until kho_memory_init(),
and the architectures that support KHO call early_memtest() from
setup_arch(), long before that. So with memtest= on the command line,
the preserved memory is overwritten before KHO has read any of it.

For example, on a 4G x86-64 guest, preserving a memfd through LUO and
then kexecing with memtest=1 gives:

    KHO: found kexec handover data.
    early_memtest: # of tests: 1
      0x0000000000100000 - 0x00000000ad800000 pattern 0000000000000000
      [...]
      0x000000013b400000 - 0x0000000140000000 pattern 0000000000000000
    KHO: failed to get preserved memory map
    WARNING: kernel/liveupdate/kexec_handover.c:1927 at kho_memory_init_early+0x53/0x170, CPU#0: swapper/0
    BUG: kernel NULL pointer dereference, address: 0000000000000000
    RIP: 0010:kho_bootmem_overlap+0x27/0x60
    Kernel panic - not syncing: Attempted to kill the idle task!

One doesn't have to ask for a memory test across a live update to get
here, since kexec --reuse-cmdline carries memtest= over from the running
kernel.

To fix this, let's skip the test on a KHO boot.

Fixes: d59f43b57480 ("memblock: add support for scratch memory")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  3 +++
 mm/memtest.c                                    | 10 ++++++++++
 2 files changed, 13 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0b3c140babd9..7159a96b81ed 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4054,6 +4054,9 @@ Kernel parameters
 			fills the memory with this pattern, validates
 			memory contents and reserves bad memory
 			regions that are detected.
+			Memtest is skipped after a KHO kexec, because
+			it would overwrite the memory that the previous
+			kernel preserved.
 
 	mem_encrypt=	[X86-64] AMD Secure Memory Encryption (SME) control
 			Valid arguments: on, off
diff --git a/mm/memtest.c b/mm/memtest.c
index 520d41534cfa..1bdee49451bb 100644
--- a/mm/memtest.c
+++ b/mm/memtest.c
@@ -2,6 +2,7 @@
 #include <linux/kernel.h>
 #include <linux/types.h>
 #include <linux/init.h>
+#include <linux/kexec_handover.h>
 #include <linux/memblock.h>
 #include <linux/seq_file.h>
 
@@ -114,6 +115,15 @@ void __init early_memtest(phys_addr_t start, phys_addr_t end)
 	if (!memtest_pattern)
 		return;
 
+	/*
+	 * Memory that the previous kernel preserved is not reserved in memblock
+	 * until kho_memory_init(), so it is still in the free ranges here.
+	 */
+	if (is_kho_boot()) {
+		pr_warn("early_memtest: skipped on a KHO boot\n");
+		return;
+	}
+
 	pr_info("early_memtest: # of tests: %u\n", memtest_pattern);
 	for (i = memtest_pattern-1; i < UINT_MAX; --i) {
 		idx = i % ARRAY_SIZE(patterns);

base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2
-- 
2.56.1


