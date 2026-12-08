Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3128606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 23:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TDMuL8v5
Received: by kanga.kvack.org (Postfix)
	id 86FEB6B05B3; Tue,  8 Dec 2026 18:43:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8478D6B05B4; Tue,  8 Dec 2026 18:43:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 784E36B05B5; Tue,  8 Dec 2026 18:43:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C9D846B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:43:38 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 25F111C32CE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:43:33 +0000 (UTC)
X-FDA: 85522445106.29.30E5D86
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf18.hostedemail.com (Postfix) with ESMTP id 656111C0013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:43:31 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=TDMuL8v5;
	spf=pass (imf18.hostedemail.com: domain of 3IpYYawYKCBErCrxz4x55x2v.t532z4BE-331Crt1.58x@flex--avagin.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3IpYYawYKCBErCrxz4x55x2v.t532z4BE-331Crt1.58x@flex--avagin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796773411;
	b=vNFweVYbKvb9r9q7wpd/yg+DxwtwmlJ0G0uRUpSmFpHrKGA7wKqMhEXRLWVNob9fK7tn24
	E/EdFoLyXy1f1leokz8DSf+FmsLNbMa+wdu7i2c4kxqhunJFJmV9nsFzTdufsz/tILo4Pu
	D+DEacaDCMIIeUNzP3EQWI7JsNIqplY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796773411;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/FcE/wPFGf/F8M4Mgutrw6IRVkldrwz0zEoI2SrFt0A=;
	b=w9YetmeRfrQv5A4UVYHWiyuBWEQ/bLyLoG62nawVarUJJL6gojx7YRXsZ+u9NmVtdqZBNd
	n3ImRaN7k0maPGA0N1GvBnqtW+rPlb5bOhQDNeFu0DHJ6omMiDpWC6s12M/XfWfoaxWNuD
	stnkEL+iZ94mZNz5Eyv8RUMIJ0Z+2K0=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=TDMuL8v5;
	spf=pass (imf18.hostedemail.com: domain of 3IpYYawYKCBErCrxz4x55x2v.t532z4BE-331Crt1.58x@flex--avagin.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3IpYYawYKCBErCrxz4x55x2v.t532z4BE-331Crt1.58x@flex--avagin.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57eb946e261so283224b6e.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 15:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773410; x=1797378210; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/FcE/wPFGf/F8M4Mgutrw6IRVkldrwz0zEoI2SrFt0A=;
        b=TDMuL8v5aF0uhMVi0RAafead/h+6sjEIVNAViwiQl+JVYmTLv52aO3W6dCYMPA3vsY
         yDsuHjB7+rcUTdLR0ai8fud51wLrWulT8wbXajrHGKaLUsWUCKhB6vVvtQJFOnnP7Svv
         DClO3atlrVpvnZQWYerYILlyZFWHfy4Ctf27zVSAqP5gD0XZWRuWVDI25rQr+IGqSb+X
         tLbaKvzyHBUDHZRchxbBzcok/XzoalY946PtMo/yKNFU9AB5iieN1uCvm9kWF2Dr5SOX
         m14QjLZLP42NDBw2WUG+Q3LDN17Gv3j9mvGZ3dHw4zKA7IYtHDg5lSaoK+jfzJrjLAkV
         r9Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773410; x=1797378210;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/FcE/wPFGf/F8M4Mgutrw6IRVkldrwz0zEoI2SrFt0A=;
        b=Ye1wgpTybQ1e4w2mBhVBXZN5nHyHNl7knOtq4EYl5CfcjcLBA1CGivGzANZ2PU0cOh
         iPiemqjSsuimgeTE4m3lBZdeSKqbze0fNi04Rm9U1l6gbZUyYHfU2uu9YUxgflE2FBPw
         aKM6LeCNgaRBVccH881RZqOPTUxQsNA0XusDU0qpIzfTjkrSeWw5EsnVtE2azAzw/rsl
         71B7y2BJrLY3ZtwNequbHPO4hUf+dcIo7st1I/jRW9LuL3GE6Iz/591wT7RTy/FjPnGa
         /5nXxWEvFSOCaEYtiGpAHjZ403bru4AvDG/6eA0XguiDK6udG0ZCQslRt6/sQdVsN9GW
         Zf0Q==
X-Forwarded-Encrypted: i=1; AL+hErGhbhRfmVt6PRx3J+r6aFuG4nct3YbgvqB8lN3IMW4pZ+nIJVDpwp3ewXxP9kkNx/mr6CxgsBxntw==@kvack.org
X-Gm-Message-State: APuU4Z8tiRsSi4qdF0ZcWSFLkcEj024rHOEZLxLXwZkalHI875Q3UVhA
	Wi1BnO9wBbkvpjisyDlw1K+LUAm8b+D2Y90EoPermL23TtuBrSD6cFLTF0btI8OQHTSX3GkJVRJ
	VOgtw/g==
X-Received: from jabiw35.prod.google.com ([2002:a05:6638:8723:b0:620:5afe:8b1b])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:16a4:b0:572:d0fb:ae57
 with SMTP id 5614622812f47-57f93d9ec38mr798287b6e.28.1796773410269; Tue, 08
 Dec 2026 15:43:30 -0800 (PST)
Date: Tue,  8 Dec 2026 23:43:20 +0000
In-Reply-To: <20261208234322.886919-1-avagin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208234322.886919-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234322.886919-2-avagin@google.com>
Subject: [PATCH 1/3] selftests/mm: prevent VMA merge in softdirty_supported()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 656111C0013
X-Rspam-User:
X-Stat-Signature: ggqffgjug6jg9af91qn9ea16d5xuwtwd
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796773411-695361
X-HE-Meta: U2FsdGVkX1/1lnwVm1QX5vNGNjTHsEcA6OrVWv7KDIZupw2JTQTZbZSuyGP/spm1E6m2tXBpncpl7O2ZgOR2YZ9c494DZxROqHROa19mmbJPPIu+DwrlcYJVcozQzJKF2KUUT01uq3QF9YLU6fodh+zuqF6WfXODFgyu6yXAvCumXZ8IqZVJzbfEGLac2LusoZ47XuKUGAfSpGcE8Zh2wlzpkAotkBgzjzzMBKXM32MGjDHIrEuGbl45dwzZXPI/fAM3cqoFRIEiqchvObDBsS4IQnEj8jEeHznrUl0Ym6fXvIAZJINhViqy+JBWb6yIGhbC4qUKHTwcseSyeKHZpDRzZcFjEll2NSOVkMjFVc4UB8FbQAsOSt4eG5pLF1rLkRjDThRI758hXYPLkZ8KS/8zlshGDPsTKIlmaxJizv9pCr2rWOhl/phBQihDGsxcT5h6qkyW4IFn+Y77UzqwiYbr9DXBlUMPrp49tboYRt+hdhVxNhAInNfi7EMvsmDg9bPatc44ff8TJZTEteDPDlUVq130BbJ6Go7nzSJ0f1sRObqZAIcMtQMFKgKLFLbDUPRFF+5ELuHzlo+MCe9e87p+EnKUK7tdxqhFJ2rrGx6rpNU8Tvmh8SvNzHn0mg3p3nip5dmcS3xjo93ZQcaW25kNBEHYhjf2q1qRNykfueMTmhmNfqao/qevcH4Q/glNaBa8PwjCWN009/S0w0p3PbmAdNFlLi5XnPTtVn8n9K8axD89t1TuLxQgeNi2xfZjScXKqRAYoCjtKTOgl0EpcbX/feBgPbl7y1H4RBpE7OSMfEBFY3cLNkqCO0PKUwyFPBFvfRkZb56q5YhQmuLl5UUwp3KZ1ogyUR1njojWiX6bZuJ9WT+49wHALa3kDLX/g8lT1T4t8G8D1ZVxzdti88NA1SDkfqC0eBlUIVMIu7JofE7Ed5+GDWNzD8OWwdDAuw1+SxZwbmHvSxjS1mz
 8qqxcykn
 0BpVpwoW7y7F1E4521PKgeV13bGbp25S7gG2705sqF6n7W8zwGtFL4ciNDf4unT3Ozg+u2562M+s5TeYO23joNKGFs6FCGoE4SFQKXMQosxmUg5O20R4vHTbTciK3Hi1YaukzA3SBBYNzjcCxlbMjG7UsPuzecbOLcEwmBnl5B/vwrnyWYu7UjAjbuRGXR/EYVlsJLf+QUogL+QZ3dHlClNSEcLBA/ft4DaKzqfDBX6SYk72cndnNdooeIXhMHVyDo3+PWpvoGImQ8ens26V1Mr5KB3j7Ot13FxqRom12I/jr2TCjY8m34pPE6TwsKgCSPIwbFUYOl3yCxM2C4VVoQ0630rwBVgNoREtZtTBZxdPZjS8nm8xoB6Z3oYPRppFWOXqwCh7rbjy4HWOd+/vCFdYIxIYL1yclCGUT0uniSWN1Kp8KDLXZE7lXor+JipzTpcvKFbT1GU/fbjXTMr06l7uwDGk3/iFTQdjtteWJ0iB2DxWkWFthFlJCZYZREQNUnMo46vpBRJtQXUujqJJWOd+sBjo1Vz5i7YpzXC59zYirw2/iA0znZl4o9y8MTRYQWDsA/PsdZGmhkssbb3N7BQkq7wXz1viswJzkrCLbV3OvYYpvswWfXlGbjU/KbnT9OLqnU7yrSmZSCHs4Ht87OgVlo+1kfD74pwjGj5XJbYruuY3UJTvbMewzz+dE+/bkD6TUZkiFo5S1D7hIMGJZC4VoRvrVovzrGePG6NOegsqNNd6hluNcoGyQRGMfxySfIxTOH4em4yU4XNXZqm+hSW+ZUM7Qkv9VlLurxQCH7vtS50rM4BMje5hBag==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

softdirty_supported() maps a test page and looks up its VmFlags in
/proc/self/smaps.

The test page can be merged with an adjacent compatible VMA.
get_smap_entry() only matches VMAs that start at the given address, so
it fails to find the entry for a merged VMA and the test aborts with
"No VmFlags for ADDR".

Map the test page between two PROT_NONE pages, so that it can't be
merged.

Fixes: 0389c305ef56 ("selftests/mm: skip soft-dirty tests when CONFIG_MEM_SOFT_DIRTY is disabled")
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/vm_util.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..b15c4fb51129 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -759,18 +759,27 @@ bool check_vmflag_guard(void *addr)
 
 bool softdirty_supported(void)
 {
-	char *addr;
+	char *area, *addr;
 	bool supported = false;
 	const size_t pagesize = getpagesize();
 
+	/*
+	 * Reserve 3 pages with PROT_NONE and map the middle page, so that it
+	 * can't be merged with an adjacent VMA.
+	 */
+	area = mmap(NULL, 3 * pagesize, PROT_NONE,
+		    MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
+	if (area == MAP_FAILED)
+		ksft_exit_fail_msg("mmap failed\n");
+
 	/* New mappings are expected to be marked with VM_SOFTDIRTY (sd). */
-	addr = mmap(0, pagesize, PROT_READ | PROT_WRITE,
-		    MAP_ANONYMOUS | MAP_PRIVATE, 0, 0);
+	addr = mmap(area + pagesize, pagesize, PROT_READ | PROT_WRITE,
+		    MAP_ANONYMOUS | MAP_PRIVATE | MAP_FIXED, -1, 0);
 	if (addr == MAP_FAILED)
 		ksft_exit_fail_msg("mmap failed\n");
 
 	supported = check_vmflag(addr, "sd");
-	munmap(addr, pagesize);
+	munmap(area, 3 * pagesize);
 	return supported;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog


