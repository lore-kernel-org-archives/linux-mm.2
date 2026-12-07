Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91CA1606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nd7WLEQ0
Received: by kanga.kvack.org (Postfix)
	id 8BF876B05F6; Mon,  7 Dec 2026 12:04:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 896AB6B05F7; Mon,  7 Dec 2026 12:04:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 710EB6B05F8; Mon,  7 Dec 2026 12:04:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 31B306B05F6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:04:11 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7136412091C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:04:10 +0000 (UTC)
X-FDA: 85517809860.12.9B9644B
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	by imf27.hostedemail.com (Postfix) with ESMTP id 9C4A44000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:04:08 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Nd7WLEQ0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796663048;
	b=Y0M4QopZuvNC/5+HVNm14stPp3OLBj/V9G/g0P3MbHyyHWq1SVOIZFYkvYqDlHg9yk5g8e
	1clFzPsfVnArME8klRQ6XJdLAhye1t8I01XmvDrQaQCyvnyNetAzIcxgkgdkbMD5h8zy3C
	CYoRcDcciuVTFQjLSAfjFzuje3XnPV0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796663048;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WX9iKjMXdYsfMvQCCZxlwstAYdN49FXMBZP/WmTQzZc=;
	b=2d3szGxcTAfTF3mGYnWCbL4HJDgmnX2ekQQ27QKwbMt6SS8M14v8O0Nl9QTuRedTcMvabq
	uRG1NZKHK/khLiCQeSOTLl/g4dZL5XX9arerbvxEAuKeymkcD/gf5pzvZyLTcshvtes6zC
	bWQDOpoXSfs+TGxGGG7l2AfUUPR0gFY=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Nd7WLEQ0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so3866924eec.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 09:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663047; x=1797267847; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WX9iKjMXdYsfMvQCCZxlwstAYdN49FXMBZP/WmTQzZc=;
        b=Nd7WLEQ0+Wd2g6AOPucrQdO0F8rK/di+8+UYrXXC6aw6lRHuVGNGmp999fMwYlWdaD
         YuU/yP7gEFvrpx4tYCXHh54daDop+egs8hF5rxNttAQ5xYAuV/j0uwxNfGF8d9/PpK3n
         8trusGtreVozNdgsvxmzx/n6/ueSXbYJ59hsqEssdufJ8l2w+2Gui8KNNpSsgPgH+iRi
         SuD2i76Jvpi4NB6M9gj5jM4i3NA1I3D+qlX0nCpHH3ekBtglTn9RooC63OZM4ENBHP8O
         gT+faYtg3U4+VYaM97EG5kPJ0g5xMIAkJUCpUAEFBsFSJsKqdNft1oMTEmTo0k5L2LPA
         FzYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663047; x=1797267847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WX9iKjMXdYsfMvQCCZxlwstAYdN49FXMBZP/WmTQzZc=;
        b=HFDHjjQjVvPTwJMpPCYNmQxHygZ1Xo3l8cLaH9pqe6Y5K6i90FbxAnPo8bBroVfIgC
         jc32Nrne4OX47tUDMDAd94iyzzo6QbBE+uX+ToDjSJgW2Gdan5IAzWS+8znJB8sFnbTX
         Ab1JLKKLtYM2+yVNoOOny6rUwzIsF92EEHVuGyysDnuiQbsIMfrlv1G0+wne+5hjyNWZ
         NpvhZf8HRW7uuOBsGD6eGt0cwNa2CNI6zawTtQSJzHS8MGL0+yuOkm5wY3Vfhml/HhyC
         P3kBFDu8D1t5IBE1Y39WOgKGiMywd4sD/SHxtFPbCgEFCEdSrjOcS29/m99kwZ3IZmKG
         mDWw==
X-Forwarded-Encrypted: i=1; AL+hErGvaWvZ8uV8mdzXZlzpAbytRC5661EjM962lpp7gujtBTTuCf+SQEitOM81ABzBZd1vdfQufiBREA==@kvack.org
X-Gm-Message-State: APuU4Z/GH4ulVUW3cplbUI5QHASJYe2wJsAZ4QSHnYd4erAO4ozrEvp7
	L4bnP/W+/GbTY3QEj/aYbQJFUPkNxI9s/9bPP6FqyISpeYZIh8Gk0nz2
X-Gm-Gg: AZFdTZdnv/2J7Hg7kdwqAg1oCcQIJo8ZrnZP1tA66rLo1zj3KkQRmv+4/VpiRliqum4
	bb6uBU5oXxJC23dQO4Y+qKZN5TRxwHx7jEbaREuVLKQZ3QUjgmfLfVR1RqcAkenRy02SlXd5pBg
	G1aLtrU/uhCZQBoHnUmZGamhxME+JWueN9HM7ZqT8U7IIju5ZR2tJjfJ3CgFa8ugZUO3NBD8ztU
	+AWw0jL6kcVrY+mdlPH4EsNYnMHEv7aVzJfFtvAZx1IOsVIRSIOXJDe5yQFwqrSvHDcDZpSaZQd
	W2CzmPezMjnG1kmBsJrtyG8mRvBuXK61iIWhAMhSzxu5DhCXeyXdPHK4Y9ARPxFu+wl5LhL9XMJ
	3cKnxELftGLMb96NRJ/LDdS2pBnAv2NBkKEaWC2mvx4JSnBkmLGUVAOZ/y4qZGBVcb7beUU9c9p
	8xV8ws5F6oHjBfgqjYUcwyFH9y0JMH7JfAjFhH5aTm1wj+PZ2veIvJN/VJ+s50yADSWiJjuYzPZ
	ZuPsFrDvMjQlKCnzOjvAYwQokl6vWaIEo2C78RdvBulyoxAAu1B0mjO8b+UyJlzkv5N7m/DDFGf
	IfDPkpkun0571k135mbmq7d8z//6j8qYqyVmaRtaAbjYHm/1CzzPAZ1n4Q6IlCP+7F/+P/N+E6Q
	=
X-Received: by 2002:a05:7300:d084:b0:369:21a:dcca with SMTP id 5a478bee46e88-387520dbfe2mr10832853eec.10.1796663047014;
        Mon, 07 Dec 2026 09:04:07 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm66347611eec.7.2026.12.07.09.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:04:06 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Harry Yoo <harry@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	Danilo Krummrich <dakr@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	"Jose A . Perez de Azpillaga" <azpijr@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH v2 4/4] lib/tests/slub_kunit: add a test case for kvrealloc()
Date: Tue,  8 Dec 2026 02:03:05 +0900
Message-ID: <20261207170310.2766044-5-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207170310.2766044-1-ekffu200098@gmail.com>
References: <20261207170310.2766044-1-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: snjg5578rj1wrufijuowxeqsgo3akz7z
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9C4A44000F
X-HE-Tag: 1796663048-343405
X-HE-Meta: U2FsdGVkX19Mn4Im4nM6eEpIqv39IWM8v6vjw/EWx64WjH4pV0AOAYu7S/azfLhk3RPP8NFvMrrNuRmWL3Ila6z5z06nfSK4R+bwkwE+3vKzOtelLgknk/WUQxFiC0Q8l6xv2yv5gQnOjseR8ZC26Z9vIqMcpQ+1Qpbu94c6LkjP6iTEwed4w3RP1jd/BJ5N797NGXIcJPsv+6b71KaKVmupvJUAwe4ggSF8DKErLR3BBgSoxhrorAgU2AopCdIeh2314chS/oM22SYMwzQlmLJh1+UxGaFJG7Ja+k+9x25RB3kHX2F5AjDoCnI8i9fIhL3xC3Kgp3kMwyCdqszq0lEvUbO48nTxTzCgdWhz6W45RTcvqUy7rYccfDdjd3KnL4HUj+up86Ry0Np7ARHSsdlGUdRpiP1164o/v6sMWODktsZncTXklBkQrysOi5Ju377uep9H5ukd5lO1yfE/BiKTlmKKh8vsqLXMYPv7L/Epm5gbnmA36IxzQ3ZZ6UEXHY9IUcBC9ntSaH7Jn3nZT1yeBDNb7gs4OqvhxQAlUFj5U2xqSkVmBb3xzyvjHTTFpwtCvML9WEvyoJyd2F6fcG1fasPv0H+Bom+NzdwBqfUzh7pLnfJ7yw2cv8SZtuWyjiCp92/Aoyvo3Q+fu0FefghcIFSJvdpOaXm2v/KIFaRkQQhfcmZ5PPY9F9NtTEUUdXaNc4NVWnVNR/E2LD1Z+BLiAD7vUJDEuh1HmPWxdUtf1Ux5xxX8T6++xZ2v87e4Wd1SEbp09JpZXMjjYw4jdHaczEcUwLCgvSDsRZlkZcoCvyGbmkz9D06OFkOU8A8nssJ6NTPQaGs+u5vR8+mUrKuNcGMgzfAvJlLQeKvjebLk1EWhVV8TkFgh6kSfjRU9YPvBV1qLMvx8iM5Pt3qowNHGLPmmEQuvxiGqtVaUQUgYkr0aavTMzMb7nwI0bAzFJ0NE2Mv1FJqaq65WEUy
 CWOEEwaO
 uBXkTBy6FJ3HZcGCloU1w409JfmjBOeYxo3ei20FFGm5+Gnhru//NGszlTtbKzE0kd+YOZ6Ba/rcTXXfZihfHaQzxj2ufw7YLvFlsbD5MIiQs7PoNd5XXiSfmhEtekzkZ/6VQeQCKNjjr7P2OykI1UMLl7xrz0kICdErZS/mnp5ZDhFsKMkoBWgCdALPppTPl0QPU6THGZlMqY8fF0M84hYHzu8jk9jqYe9IKCBA/n6f4v3aSBUr/mbDCIpXPObT3iVl1ZhY8FrcnCU21v9dc75p3c342YwV0Ue81C2noyyjPP/Tce0HfO9S5Re8R5rBi++I0qMq8xcGdwxQG/QliFkJx3wIk3C7hTd0CS7g4PS3/MMPJ18P/PUyPHbvAH3WuyJXi5mlsIZ1IYeKKfKHblJMb96ANJJjd++NuFA/bpucu30zARa0R6oOw6neMmZNmmmjZ3GtN+/S5x5zdzNxozYw1nU326MVr1srAje53VW/rytSGcv8GJqWqViTVAf6DnHx3oTtuHrkL6SY5t4yWZ1Y0m83xxxArfsUCYTlxQ8PhZ0m+oi2OhKE4UpDZJWiLLkul7mNoblhMJOtnUVc0ckQc+wfaPeDYgtXJeemhsC8BZH36l5e3QyAi6SQ2NtNvC8DPM+Ubu7X/7zik5QIVFgY0bya0MejE/Xt1PH33um2QUyQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a test case that kvrealloc() zeroes the bytes beyond the requested
size when it falls back to kvmalloc() with __GFP_ZERO.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 lib/tests/slub_kunit.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
index 40427f7edf4c..acbb53e1255b 100644
--- a/lib/tests/slub_kunit.c
+++ b/lib/tests/slub_kunit.c
@@ -324,6 +324,32 @@ static void test_krealloc_redzone_zeroing(struct kunit *test)
 	kmem_cache_destroy(s);
 }
 
+static void test_kvrealloc_zeroing(struct kunit *test)
+{
+	struct kmem_cache *s = test_kmem_cache_create("TestSlub_kvrealloc", 64,
+				SLAB_KMALLOC|SLAB_STORE_USER);
+	void *pin;
+	u8 *p;
+	int i;
+
+	migrate_disable();
+	pin = kmem_cache_alloc(s, GFP_KERNEL);
+	p = alloc_hooks(__kmalloc_cache_noprof(s, GFP_KERNEL, 64));
+	memset(p, 0xff, 64);
+	kfree(p);
+
+	p = alloc_hooks(__kmalloc_cache_noprof(s, GFP_KERNEL | __GFP_ZERO, 48));
+	migrate_enable();
+
+	p = kvrealloc(p, KMALLOC_MAX_SIZE + 1, GFP_KERNEL | __GFP_ZERO);
+	for (i = 48; i < 64; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0);
+
+	kvfree(p);
+	kmem_cache_free(s, pin);
+	kmem_cache_destroy(s);
+}
+
 #if defined(CONFIG_PERF_EVENTS) || (defined(CONFIG_KPROBES) && defined(CONFIG_SMP))
 #define NR_ITERATIONS 1000
 #define NR_OBJECTS 1000
@@ -517,6 +543,7 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_kfree_rcu_wq_destroy),
 	KUNIT_CASE(test_leak_destroy),
 	KUNIT_CASE(test_krealloc_redzone_zeroing),
+	KUNIT_CASE(test_kvrealloc_zeroing),
 #ifdef CONFIG_PERF_EVENTS
 	KUNIT_CASE_SLOW(test_kmalloc_nolock_and_friends_perf),
 #endif
-- 
2.53.0


