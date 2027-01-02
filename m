Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F92A606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 07:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=G406HT23
Received: by kanga.kvack.org (Postfix)
	id F215D6B00EF; Sat,  2 Jan 2027 02:35:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED1FD6B05B1; Sat,  2 Jan 2027 02:35:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE7B16B05B2; Sat,  2 Jan 2027 02:35:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BA7A06B00EF
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 02:35:41 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 228E2140407
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:35:41 +0000 (UTC)
X-FDA: 85610726082.19.FB9F73F
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	by imf27.hostedemail.com (Postfix) with ESMTP id 33D0440009
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:35:39 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=tle.id.au header.s=google header.b=G406HT23;
	dmarc=none;
	spf=none (imf27.hostedemail.com: domain of 8@tle.id.au has no SPF policy when checking 74.125.82.49) smtp.mailfrom=8@tle.id.au
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798875339;
	b=2y9rBFG62HpynGglRP5B4C1UtQhJFM8AurOvMp04kiWd5lT5OJ290b2ORm/aQPjkhYONlw
	52PIyFI04N/lfzdaNefy0u7dCOH0qx6AFLUZxIOqr9GzuDKK4XyeDrhSrDvihBxmGAe4qQ
	YfByHp95DV2o6sk1VE7MQm34CIPi59w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798875339;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=HH+cx2A6hkf+FvljbHRYwGbf4EbnetDi3YlKWR44FMk=;
	b=W/sjQOuG/l17U9i6nmQ+KkzLFE2sZVkVka3VWt4DliyYr1BA+d58oPOKRBG3xCRI6i5B49
	Afi/m4ff8wd/nhLeUY9UeO9nQrNByO3isV8h422VakbqZGumnWuml81LSv4fYjxWaKxNM2
	2TFD8PL34uKQOj650hy4CGKwe27/t3k=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=tle.id.au header.s=google header.b=G406HT23;
	dmarc=none;
	spf=none (imf27.hostedemail.com: domain of 8@tle.id.au has no SPF policy when checking 74.125.82.49) smtp.mailfrom=8@tle.id.au
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b7839816d1so14200482c88.1
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 23:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798875338; x=1799480138; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HH+cx2A6hkf+FvljbHRYwGbf4EbnetDi3YlKWR44FMk=;
        b=G406HT23OFWXQaBEUeZ3RRbA1OKidT5YyolRlTbiIrIuykyAgTnftark8Jfv+mjfn+
         m7FCFLGTIXpmGn+1hDK3M/4VvX9Akian5UPTThVBmYW+2vVVgi7FjTVAR/2Gdl+dtWWU
         VgwH5K7PXgffNZuOaDEb1y526R/GXgqwvMkTuoSbpATmc8DlbEpQVr/29cP0wiVv5eFY
         2KgceGphF4P+xh1EkECxRnLZM8BmgzYHoAp6h3cavVfwqSwxfM9Nic2NhZJP3Wxez7+N
         m+N4QXAm1d+7kmaTQr7YO7fjcXcuM4w/zTh/4KPdYZoQdY7BA5QY9XcO3yQLt6cm0FPc
         T9Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875338; x=1799480138;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HH+cx2A6hkf+FvljbHRYwGbf4EbnetDi3YlKWR44FMk=;
        b=LarFOTuQb9HdxmdAvmhnbETSR7H9h5ndb1P/UlpEl+tn9LkOopdD82spKTgxoqUUR3
         QCSQSHnmCNfcEYw+6Rd3wAx5kf6brDIrR1NMMy72Ir9RnrdkHlxkYa8WczKnXElYE7Xg
         C0PJTnbqDemGTSLh3b4gObicigiw/sLGl7yj/Y4VhefsZjTZsL46gkrvgZ4XOXt7+j19
         /Z6NH7+vYAbB+2Bi2UCi9r130DGhEOieIyZg55ubO06ppUYfKJLzs9czatrvJWU/gAYT
         4r74RPKW0T9xFeqGAP/AeKSrE32BC871pGDM5n3R44AWy8IMfsY191eOpDpyzvWAslLs
         +R0A==
X-Forwarded-Encrypted: i=1; AL+hErHF6GndudURIMh+Vh/WPjxFYeML4MfGfInSiBuiLKEZEXXL5UNtTAEzsB7reLquwwOV84z/W/8Jgw==@kvack.org
X-Gm-Message-State: AB4q+uE6nDYkQXLXmNxxH7pVj5/WDvrltPsyjARMUjBRcXzdGCASvSbI
	tJ70IyqKQU3hIBnR3ZYZCGkw6rk0Pe8GR4BkL2zfhDVqHD1S94NX3FVM99S6/XdRq1c=
X-Gm-Gg: AZFdTZemONXuddx9d8rBkSO/NFYTm4nSpLJjsi+FfqnfOqO3ktoRaP3sPn9U778mkkf
	XGQHw61d8ZDfsHp8gWFsygNcs9ufw3N9klaW/+8yo7g0/bKnnso1MDPfl/nVFGR2dxUVVU/pPVg
	mUJgQEXU0zHOl6qNuiIa48XYjTuoq6azWlbL87PHtdHVA2RTpmJzjuTfY8CKZm6ng4Q7Z75DcIt
	K0nwMAa+hfcvXksv+YEnWS18lKBKdFf7GSYYVBp7voXriXJAEKtnmLgLUmAoCNB/v6ojy3M7NY/
	odn66lhqLT+iq7QoJXR7mfMTj6G9X0QPw8/JDnGbBhU6bugZOg94oGaHl3yBUUYStTLYVqUN04x
	yqNKyyHenVfnHqGzy4tWfum8Yoa4u1q529N+s+kyGQSGdXwYdesjEtnuYa044jws8PVG6af1XsM
	RgMySXW7BFLiyUewCRQV+53lnXYSuQF7PYRSieJD+S+DDR37gbSfJ2uq07iv1S0p3ZWxVFg7Por
	yAvyLDCW0wk9kDe5FDYHTCKIr0GmjpFk0Qyt/3Yc1NqwiNOsUa3UPVgB4NDsyM70WNDV/cnpv5L
	UtceAl/whjpGH8dzx8Gm1OhKbuL5zujOr2R8uT3Be24R6i4WU6CCYoynzH96IS1e/yPzRP70N5C
	l0KEa2fZPRvUsFKCndd0coXtXXkd1zEbFRYZ7bxdNwpT+f15+ncQlyelv0GtnhBnSDROFwBQR2a
	/eenuTnTwef+xFGQ5W
X-Received: by 2002:a05:7300:3b1a:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38d7240d562mr18586503eec.3.1798875337842;
        Fri, 01 Jan 2027 23:35:37 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-20fc-6b41-4b2f-ea98.sta.dodo.net.au. [2403:4800:34cf:9200:20fc:6b41:4b2f:ea98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm90123891eec.8.2027.01.01.23.35.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:35:37 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	linux-pm@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 0/2] powerpc/64s: No KFENCE reports from creating a hibernation image
Date: Sat,  2 Jan 2027 18:35:24 +1100
Message-ID: <20270102073526.32191-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: nuo1yu66qduhggsocteg7argchstnfu9
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 33D0440009
X-HE-Tag: 1798875339-532148
X-HE-Meta: U2FsdGVkX1/Jb3AYCvkWo6z6r4aLrDp19+HmhlYGFgjkWhEWzKGQ/kRD+No8PdPotZ+qkrAgGKiV6OC+/vHt3pF9Jv1L/JARs2Gi3C1PrXTDj7La/beMnOUzQwRsyQC1jmUjN7KGtaPSSDQ8ANvx3mB6MH5tTNxVcMghraOIyagTbdeoN0W9DndX1wP6ag71htNNkzJD93ZiyBoF+rxJ/69mrHVVqt9KW/lugi7D8jtoF3dM2gf17XRaov1NHECnGLB1FyOqWxQsCiue6uY7456XVvIoeITeVF4MixZ2uYmhUVn6yLSC8/QO8fRHY+3nZDk3mBdl5umQXS1ZH2ITOCZH3pC6sxE14ATry8lc7HFVizPkwSjVJsEDLvafKwYhHT9NnX/n3V4v6XoLBS9iSgxYE4CZXEX7VZHWP0FMqHArQ0XntR7J2nvLFYe0mdIr8Y37WqaV0MIQIS1qfuR685hpDzJkaufPnrSjslyFQGYZUYjPnORdXS5f0EnJ8Ur7PgEOWNwEhBXu4GWTTnyvThjRvUJQsTOw55XyCeWbJoHspEepIsvqeuf7iB0GzLXzP5aT4F0+aiTjnZNnKWsaGdCVLsJFaKZ8dRTghxSGwpeozDN9n/QVbijHYJu0XNuYnEU76C7CZKNyBM0DviY6MsY4U+nu2d31wp/iOI8lYFUAoXFE8oJrOynZZEk+seTP5kClDZzSPQPMAGe1zY3KXBCMyemB9QPcd6312Vypz7U8KY1ezLdStpPC3cnE0SSWx0fGo7oix1BChkZtA1p3KuI0d4o/Qz2tk6A8sZ67UNyCleUqZqBd4OUoHNMS0R8tvCBeXyZpyA3xv1hXNTNJ6oP8SdKuLQp8LotipH4uc5QWBBgpUjMyou9LcNb6SXUHN7x+sCpdIch5f2hg1HBFrPeQcELrQYl7+SLFkE8fQOOx7kxY548qFwZZ6CosBEiz6SeoQxMdgp9E5l2NB7R
 Q/GkiyBQ
 vvw5aBhAmOt1JYgtH64aYYnvc8qVqRCMJLIeCKNV4kD6ho80XqvyVVBAa2VhX14pT5fJDlLMvJyLhh+3T503NB69sZBkAixhJRX+I5dxaazMU58Ev9LnwyY+V0Nt9QNftrfOzoCSd0EQqQTEFXxgM11kiuRyY/psyeDDd9znTVwfxteyxAmB3nQGdkxDjQNVDEi5w4fkQtZ0MhIifm0pw94KN1posTpUu2kEHwIANoIvSfKDNf7Vc7Sjcl028tg593IjajgSUF87xbNnNFlxytrbyP/ik7aRIBkvqmn+uzgDOXaWv33nomKF6YHGI5qQDOy7PJ6xxuWJunyo+Xukn4Ww96ikpf25FzBp1A9gDfQokKlm3UWGfmHTyTpjtTqGVJ51fgH+bxUGE6fkagHYkgbz3YJj+xWtsaLPIsOD5OU2BjF19jl79Gv23084+sX3WDVp2KFspZmMn7yx8R59gi3I0T2ahGYH0q5F4xcfJiv+/9pVDAipZnm0qQCaH4YM3eBbTs2CTxgGmv7ef4TiX9CLoXfM8XVZ2RBSJgc/gXCcqDN1CWpymBNWN+7VIZcT+3QTnR9ob56iCeJDwcY3elHC5qVmPa2uexVGmVrzP5Kla54EVMbIdk1+Ij55oiDWnDhikbjYDEPMGT6A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With KFENCE enabled, creating a hibernation image on 64-bit Book3S gives
a KFENCE report for every protected page of the pool: about 290 for one
image in QEMU, and 488 on a POWER9 machine. The snapshot asks
kernel_page_present() before it reads a page, and on powerpc that is a
stub which says yes.

Patch 1 lets an architecture provide kernel_page_present() without
selecting ARCH_HAS_SET_DIRECT_MAP, which brings in more than the answer
to that question. It touches include/linux/set_memory.h and a comment
in kernel/power/snapshot.c, and changes nothing for an architecture
that does not use it.

Patch 2 provides the function on 64-bit Book3S, from the kernel page
table under radix and from the slot array that KFENCE keeps under hash.

An earlier version of this that I had prepared, and not posted, selected
ARCH_HAS_SET_DIRECT_MAP for powerpc instead. This is the smaller change.
If the hook in patch 1 is not wanted, the message of patch 2 names the
alternative I can see.

It is on powerpc/next at 18aa406c518c and applies without anything
else. The tests were made on top of

  [PATCH 0/6] powerpc/swsusp: Resume from hibernation in a radix pseries guest
  20261222230445.35663-1-8@tle.id.au

and of PowerNV hibernation patches that are not posted yet, because
that is where I can hibernate a machine. The message of patch 2 has the
numbers.

Trung Lê (2):
  mm: Let an architecture provide kernel_page_present() on its own
  powerpc/64s: Tell the hibernation snapshot which pages KFENCE has
    unmapped

 arch/powerpc/include/asm/set_memory.h |  9 +++++++++
 arch/powerpc/mm/book3s64/hash_utils.c | 24 ++++++++++++++++++++++++
 arch/powerpc/mm/mmu_decl.h            |  1 +
 arch/powerpc/mm/pageattr.c            | 20 ++++++++++++++++++++
 include/linux/set_memory.h            |  9 +++++++++
 kernel/power/snapshot.c               |  6 +++---
 6 files changed, 66 insertions(+), 3 deletions(-)

-- 
2.98.0


