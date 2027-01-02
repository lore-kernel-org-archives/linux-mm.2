Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54A5B606A68E
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 07:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=LK2m/yu9
Received: by kanga.kvack.org (Postfix)
	id 81C7F6B05B1; Sat,  2 Jan 2027 02:35:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CD496B05B3; Sat,  2 Jan 2027 02:35:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 66D1C6B05B4; Sat,  2 Jan 2027 02:35:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 00A0A6B05B1
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 02:35:47 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 774031A04E9
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:35:47 +0000 (UTC)
X-FDA: 85610726334.29.41021FA
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	by imf21.hostedemail.com (Postfix) with ESMTP id 863E21C0009
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:35:45 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=tle.id.au header.s=google header.b="LK2m/yu9";
	dmarc=none;
	spf=none (imf21.hostedemail.com: domain of 8@tle.id.au has no SPF policy when checking 74.125.82.171) smtp.mailfrom=8@tle.id.au
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798875345;
	b=jp2AgkMcfl7OyD+3E6bOsWakxomTz+FhI3zEus5SsevhbA+Ht7x5FRGZcbB79RCtxrcy8e
	D4pHyKYz/cKUAxED8FC563iANh6LBhaS7PHGm2245aClV3bEJcpjLUBAGrcQuqT0J+/D19
	57LleTPY4QAgPWSgCVhrBsVU5pWmdck=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798875345;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pUwwYD3/eDa2+x5b6h17vKj+fY3w5tuKRsGEnhH4FyQ=;
	b=ovF41H53HPhWFnQWwiGnVDu+M5GfxH8RRRco4lHIESIpQUALYtCCy6XyMlTS8wjEoWtMee
	zgqlQTpEBd8UUk3tNV1LV8t7wmJI0HeirYNJC9mJ4XivpwZ6poumLWO25Yq6kh3PVvheBd
	iQSITJIJuohMQ0CyjwWD/jmqCUalP78=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=tle.id.au header.s=google header.b="LK2m/yu9";
	dmarc=none;
	spf=none (imf21.hostedemail.com: domain of 8@tle.id.au has no SPF policy when checking 74.125.82.171) smtp.mailfrom=8@tle.id.au
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa699ce1cso15834201eec.1
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 23:35:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798875344; x=1799480144; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pUwwYD3/eDa2+x5b6h17vKj+fY3w5tuKRsGEnhH4FyQ=;
        b=LK2m/yu910UjK1uJMKKsaBb9iz4QUuTR/SPwyyHjF/YF1A8iwwSUba8qC61t0+O4OH
         /3FsUkbNRCNX2RuddWmWUx7WQ2MMbeVNCYeIHGiPJDMq59MOB1FpiTAXtewAvNLXwF5O
         7pgGWMWIMCw6E2WtAnct9M8wgxYrw5aB1tkZvgW+i/o4/1SSg+k4hb5zMJMsOu25UOLk
         UBotv0hGxDCkW8vrXh03xJOyyngDCzR6T3u0WPxlbFs00ontU8eit7pS5DoyfCZeqgm1
         Z0DzdKqriL9Pv4wSg3zNSGR8ZEihYkpk1nIcjYkDMp+zMC7K/VaHv/VdVjZ9NWMVdiTF
         s/gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875344; x=1799480144;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pUwwYD3/eDa2+x5b6h17vKj+fY3w5tuKRsGEnhH4FyQ=;
        b=BW9DLKljoY3uSphez5krYwIQIIVbNFpB7/XRLQwrluVffc2z0buNkBGDcrtePGJ5x+
         S9DNgOQnmuPg+cYvAwXdazcaKKDZtVY6xkVzAUMZip9gU9KgaW2H9iZWtLCWLRw1Q5eL
         XVsdxIegdbf2Z2X62+u6NUo/jfPOUVwEI2z5CQSE2KJh6GP1JpFAuk8EiSBZYTDT9oK9
         LnOTe+ZOiAsDbJWvXfbKcWlziubph5xHNEoCKaw8TVnt/vlXO7dPeB+um/X6sCCWRmaO
         eXeIZBqidRAi/lXjl1YCvzcUEXiZwOkFZDi1j4xu3STjNzi3yg9Avuf9wmRaofB5zlWj
         0V7A==
X-Forwarded-Encrypted: i=1; AL+hErHUB6rkRUr05IKUkKSkv+w/SjVvPyc06VriyuaI/MmZX01iLfMiSw6BqIwJnWfxKjM+wAd4jNBOuA==@kvack.org
X-Gm-Message-State: AB4q+uG/4Y/as+6sw47h3WKT1/x1qx/9VqrZcZqcwSTzowPgxAsZv7Z9
	QObjFtCaejKgCSvqJJVgR3MKci+vI3t0FFCFcCZCbJTX9SARh37SlQTQB4pnUFepJ0M=
X-Gm-Gg: AZFdTZepvWWXo3agrVQqXQje29IP++4XI6H9tHpeBMLyVUiCTWYC8Xae9KS1rw5lYb4
	esGJ/CZWFp8tnmzLnUaIp3+oe6lBuJD9NlYEz3EWCLlgyvEfUNQSPyf/WLNASdvLf329rJTSnbL
	gfvK+HLdBBp6XMQfGylHHqLItgDunr6acYM8xa7ct3PF83FlMKuXFoStb40GhYt2Euj5gEwErNN
	CmusfZDyhjZYSWe6Mu6J/+kJD623eW2rAYau04FgSkshbL6tgwlWhwZ5N61y6W9p1pYmbu4jZmr
	nx7E07LUuZL/5KuOMRjP8SidqZ0LaaNdZxXipU2gTr4J9dNeYQa0Eu5ceAbPp+Tc5uB5kRZ1rqu
	ga5s6HbqupUYQuqmLoem7zMUqkRwGXE/5QjE49gfxQpTmb+nXuMO6VsW9OoTmeDhqzsE/i7IHMx
	NBPhRFvT7DHbJLMkszCmtooMuLrEbNcGcp6seuowOT4uG83MusO6rO6HWSir7DQygGbMvlBIUjN
	kxW/f1dpfLMAf1JHTuL65sDrmjdPNAUiVVAPwTX3ktW3gup/DfZETRSADzh0dYC1PYo6oWmTeKa
	1j/ZNMH0Y24WiV81IfJdD8Io79i38TZUNE5ugLYlKE2RygTXJMXTBo5qVaR9XCzvEZYELCUlyFC
	WWybaD+qq613NM+jT2LhLBG5ApXSHqruNON+FRN2rSPhzc151U831dl0vDQEwAxWzY4IJBziZP/
	LlFsk02vZC9DFYfgc=
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr47944649eec.11.1798875344175;
        Fri, 01 Jan 2027 23:35:44 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-20fc-6b41-4b2f-ea98.sta.dodo.net.au. [2403:4800:34cf:9200:20fc:6b41:4b2f:ea98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm90123891eec.8.2027.01.01.23.35.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:35:43 -0800 (PST)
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
Subject: [PATCH 1/2] mm: Let an architecture provide kernel_page_present() on its own
Date: Sat,  2 Jan 2027 18:35:25 +1100
Message-ID: <20270102073526.32191-2-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20270102073526.32191-1-8@tle.id.au>
References: <20270102073526.32191-1-8@tle.id.au>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 863E21C0009
X-Stat-Signature: oibodnfszpjh9twdiopb8jsuygkw8dio
X-Rspam-User:
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798875345-404982
X-HE-Meta: U2FsdGVkX18YEXs+f02B87poVRBO+A1M8LtCz1/L4WpfwhrpU6g89kpIcvzt8fyyBYc+CkBRZ+lcqguMdbcmBWt+SiQL15YP/xqaWjHlimnyqrttGgwD3VhLDtURrKtSUHZjy9BhmjqXi+lJQPBaHExlMwZ/x0x1NnrPcFy4qEWzDxG/eiMMlPjcB10UNNvx9qTw2UeyJ/3oyfqmrNBo6dYRA+bTAqfVfLWq23jWzqGHHntzfxoS9JCxfuO3rCiuw3ozdPN8BlOrdEZQQnfiikLDwKCUOpTLBNYtDuk1MIB1Rf2/6FrN0+jEj6z6SM0tLpqx7WBnWveMNF/Gl+1ZqMUdvi4r8MwuOCKKAsY48gpyvDq6OpjUtgrZruu1+HYTdryW0zJEYsqehuzUrK8phuWxcR9efaFmxTAqdnTM2fIMakQnroFtacCvRUxBLFTp1ZgsTYXs7QQ+W+qPlwx9h5LHBbi0hAJZBkBYWNwD6FzGz/bhsWdG/V8uD3jvLwsLxCnkgw+X/Hvb+eZ9Zt0RUCIbo7s/dKy/qAb4Dv8RCu/V4scDwr3dblBiOcpcQNcI9NA9GORaAfNzFfoy0GZDs6zNMvO71uyZcvmPDWmIH7/iW7MqVEkb93VhGqDKLG4ORdtlfl17HP5FF3aKFL6PYwYSTLDjGZfhBmHrMo9Y1EP6Qs00A+B2Ca0oYcj+QO3eSFdXpI165TPagpFogHNTPhYh+wuO0VdN1WTMZVGL65ZUXoJM67pC1cFkYQUyWojrOSKOJUEA94Q2WK+wyyo1jRiUZSjG6ntq4AOYDzCpABbjQlDenCXb15gOPKFVvzDRVQiHSLtkUZzj5AwnikPPWnOEPfUKRLefb7yfBiD/G0SbIhJH5wg4T0XxTRq3NBkPTtqd5WCcSsAV0KZJVDI1iHENFFwKJBsgp/HF10fvGQR4f4YcEouVFOP1A9XTBCSbnpYaHZ0N9TSPeyo5fa6
 a54NBSAO
 jqIbGK9GDUaC/I3XKdOzmIZ/4Sn+bkgp5p5DlUEMUbUoiWN/rvbAP38Mevb2gYDHcgZJqrj/jQA8KgL4KbNlh6lJMcM56TM/VXnx58wMCOt3QGFdZX2D/H4dnWiIQTYV00hnUVqxESsJl7WextRLsz62P2LCISrJKu7/83JMxaBiEyeNC6tEafoELBs+aWrRqkOkFGXbGg5CpzPjiXKLWKC06DkyS4VMbp7oR02HnIpj3N7fPx6vNFhB08FMgKf1h4kXwbJrM7p8JGzKnkin603lbQyDEGPfq0/ErMNyuoV2zzbAvQS4O6nRuCa147mRsfSIVxPyGzBM4cYeXrxQJ532fdujy1dn50cKRnEHbxADv8Urx4UB5mhSx/TX5i8FA03vhH1Gr24kskxpE3v+DjrOwrBPyZAPWoOd5TP0zm5eGR/tOF7PnU3SRxiWzxWa5NFPiviFHJNDrFHeUU7JbdaK0QQ2fTXuaSIMD2Cz/l6KZnI1nOmOjf3fxRncWpqkuuS78itRoAAdQMVwL7/tN8eEJo/DSD2GW7uj7CUwkdbnQ9Of6iT5PQ5tO4xHR33at9dgNub9glIA1HtpglgNLMGn7xapRjHrh5ofhH0gHgxvEIwgGdatjH84gktSYlgzur5Y84ZZv5z1xTlRDPjDFbDFBsTyAHNfEW5irIZLWxAJUPfIfOV1vSAiTV+roMmSwvfIz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kernel_page_present() tells the hibernation snapshot whether a page can
be read through the direct map. An architecture can only provide it by
selecting ARCH_HAS_SET_DIRECT_MAP; without that it is a stub that
returns true.

KFENCE takes pages out of the direct map on architectures that do not
have ARCH_HAS_SET_DIRECT_MAP, and the snapshot then reads them, faults,
and gets a KFENCE report for each. Selecting the option for that brings
in more than the answer to the question: vm_reset_perms() starts to
call set_direct_map_invalid_noflush() and
set_direct_map_default_noflush(), and SECRETMEM gets built.

Let an architecture define kernel_page_present() without the option,
the way can_set_direct_map() can be overridden with it.

The comment at safe_copy_page() said that the stub is what is used
without CONFIG_DEBUG_PAGEALLOC, which has not been so for a while; say
what decides it now.

hibernate_map_page() maps a page that is not present with
debug_pagealloc_map_pages() when the option is not selected, which does
nothing unless debug_pagealloc is on. So an architecture that does this
must only report pages as not present that the snapshot does not copy,
which is the case for reserved pages. Say so where the stub is.

Only an architecture with ARCH_HAS_SET_MEMORY can do it, since that is
what has asm/set_memory.h included.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 include/linux/set_memory.h | 9 +++++++++
 kernel/power/snapshot.c    | 6 +++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
index 27c32fbabfec..37bfda7aed47 100644
--- a/include/linux/set_memory.h
+++ b/include/linux/set_memory.h
@@ -134,10 +134,19 @@ static inline int set_direct_map_default_noflush(struct page *page,
 	return 0;
 }
 
+/*
+ * An architecture that takes pages out of the direct map without
+ * ARCH_HAS_SET_DIRECT_MAP, for KFENCE for example, can provide this. The
+ * hibernation snapshot cannot map a page for it then, so the pages that it
+ * reports as not present must be ones that the snapshot does not copy, such
+ * as reserved pages.
+ */
+#ifndef kernel_page_present
 static inline bool kernel_page_present(struct page *page)
 {
 	return true;
 }
+#endif
 #else /* CONFIG_ARCH_HAS_SET_DIRECT_MAP */
 /*
  * Some architectures, e.g. ARM64 can disable direct map modifications at
diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50b2e..a34466f3cad4 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1444,9 +1444,9 @@ static inline bool do_copy_page(long *dst, long *src)
  * safe_copy_page - Copy a page in a safe way.
  *
  * Check if the page we are going to copy is marked as present in the kernel
- * page tables. This always is the case if CONFIG_DEBUG_PAGEALLOC or
- * CONFIG_ARCH_HAS_SET_DIRECT_MAP is not set. In that case kernel_page_present()
- * always returns 'true'. Returns true if the page was entirely composed of
+ * page tables. kernel_page_present() always returns 'true' unless
+ * CONFIG_ARCH_HAS_SET_DIRECT_MAP is set or the architecture provides its
+ * own. Returns true if the page was entirely composed of
  * zeros, otherwise it will return false.
  */
 static bool safe_copy_page(void *dst, struct page *s_page)
-- 
2.98.0


