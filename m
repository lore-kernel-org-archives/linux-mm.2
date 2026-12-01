Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B10E0606A334
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ReFEChUq
Received: by kanga.kvack.org (Postfix)
	id 8A0FB6B05FC; Tue,  1 Dec 2026 14:16:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 82B1D6B0675; Tue,  1 Dec 2026 14:16:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A5086B068E; Tue,  1 Dec 2026 14:16:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3C77B6B05FC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:16:56 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5DC14C02C5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:16:56 +0000 (UTC)
X-FDA: 85496371632.02.A886445
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	by imf04.hostedemail.com (Postfix) with ESMTP id 7D52840002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:16:54 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ReFEChUq;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.54 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796152614;
	b=OTS4DuMbkvDObN4IR4YY55MaTjQNck9/OaeIzKxiMH8f+aW9D8HxCOOtYAnD+/Gwc5N19z
	ddSuP8h/aZLRTf0yX0BkxF+uee9yKbF7qwQjRj2KYbPujIEKWw6zM1JR/gpdNFiITEr5FC
	LPQgARTWtM96Zge5nKUFa7ZVDXa869U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796152614;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FxnNsZRnKwYb5LCvTbT7dCfg8xswZBBlrIau7337ONQ=;
	b=ZIsHvWJFE/L/GMD0ipc090g8xzIYDiqOJG7JTJ6GAgpQVpkK+0hS2U6BN7QgXZ/SPLXub6
	jRx78LyS83jAFVGGh1FdeBVj5qLqmPA5Hlr97vMzRycyowmPrLyoDMytipYp+et+inZ2V5
	Y6XYA9jRmxhtlJGjjgRqPotXul/62TU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ReFEChUq;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.54 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921342fae7eso121421816d6.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 11:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152613; x=1796757413; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxnNsZRnKwYb5LCvTbT7dCfg8xswZBBlrIau7337ONQ=;
        b=ReFEChUqTa7FXOHcEh4LceFxnZZ9sDZNQ5Lv6gXy4A7tQqbFmAe5mwW9iiVYhzqT/7
         0pDvryax+aymxdRGwTgKzIWFmJnlna+FCxV82MwyjOYHwita+TzBge0wiMVgXGHKwSLY
         7HpGbiJsbzxhgbXkjimW6zWmt49E7ocXwJC5djdO9vepUM6/MlwMgB3gcYmL43CHmRdp
         qtiRiB98X280yR6RAnjMborSstPhNhS6MfcfU0Jm7ncY0/xa+IAS1iMeRWClgu/JpMnJ
         fQeSiI4Fg6n2kmqgG65c3pCGAwEGEq/DLn/urr20hn7Di/Od5Ex9zKadCH4cLcQmqBf/
         zAjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152613; x=1796757413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FxnNsZRnKwYb5LCvTbT7dCfg8xswZBBlrIau7337ONQ=;
        b=2jfMlPjSyCRQa6sd3pji8rkOVb0xt2RNG4HkXfnVuo+LQg78eBJlRtBuE63CxeBN3g
         8s7fsbS3iEQhG/2BKtpIVYTactSzWX/WcEmDWzTqWb73Ll3vjyjwIvNSVx61hw+NM/0T
         TqBkBzVuswyyw7CVEIz3vSTKulVi4MS+7QMW182hLLY7Mjby1gkxCNbE9OcFoQ+EvUsH
         MNQtICF265CesSf8ZwoobbW7PWCG9/AygGF3F/XaYDNz94C6F4bKFmzS93KxKUlu8EMM
         V62uwMkGdhOG5UPkzP433cYSGCTr6omCpLjep3r5kpcJtCvOKLWEGMn3jeoAYXr0SCIy
         NKfg==
X-Forwarded-Encrypted: i=1; AL+hErGHQrdJeCYg64TXBR/SJcLzEyluQAhQxyXO5h9U7RiYU6Q+Pxbp8TbqGydnI8ihezzO60x+wrOpeA==@kvack.org
X-Gm-Message-State: APuU4Z9ZlvURN6u3Y2oVo4+Mi77i+JzyvBJ4ah85qhUUCEq05JGU41Ew
	/huEKf6QtGcEWaBQ/ewmNDVZBBpB7L3bRPjtDLNmSshawEVXD6pixb92/337sgJtzWc=
X-Gm-Gg: AZFdTZe1pZwY7RPz8EWG1f5lit9fHValaj/wKhkf8+/8HRLC4p5AKSeyzOFSzJ/OCB+
	d1HO0+FQ2huu/MFDVCYHWIRj68liAlKCKQKptAdXwsKGMKXj8ttt/WW5Zi9ON5LCjjmvoZzDiZg
	MRebNdYs1wamQfGt7oyNdw4Gvjkb7ofK3lfxPS2optc7PUWsMuLc9hKEFxYJwaoeraWnQUSgBFO
	GKXvM4v48Gjmdo6jASTMflSLmy4deBITcJ4plg9H+pDzZZCLd7xRJ7AEj12tvtceVwCOWVsNiui
	XBI/3s0V92TfyuJutZ9ATWTukxLjWyM6vs1c/zZbPn2UDG2Yf2r91ic1WMdjE2MA5pgR2Go0yWQ
	S47HeRuP5H8V+xvRgqTpPsTSgUVP1cYfb1llkT5Uo5Bs/1Q9X4dvwIdZ+tkAgd1CaiI1HpGIcye
	xtYN5InKLp+RFvHRx24Pw7+HvOmpKeGm4m4ZLNjv1tKlL8rLWDmi7JlznJeYJ5ejJhNQR+chQyc
	LP2XYokc+/mWAUHMbpIoo9AnP0F+Ua0qbUgAh3vJabV9jLV/9p8uOO8bMWGFgTBvojSJ30fc8Qw
	HDd5BSTbLyjLVI4mpnPIVGiHm8h/AoInyK0idrHPN3nhwDh0XREkKTJ47jid4yEo8nnW8eiDvsd
	pACc0
X-Received: by 2002:a05:6214:820e:20b0:921:3004:7f46 with SMTP id 6a1803df08f44-92134af9247mr570568626d6.53.1796152613578;
        Tue, 01 Dec 2026 11:16:53 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349ec64csm332498256d6.28.2026.12.01.11.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:53 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Xu Xin <xu.xin@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v5 2/3] selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
Date: Tue,  1 Dec 2026 22:16:42 +0300
Message-ID: <20261201191644.44219-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201191644.44219-1-ndokutovich@gmail.com>
References: <20261201191644.44219-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: qx39gxtysbc7t5dxb3uxnudfr3gukew4
X-Rspam-User:
X-Rspamd-Queue-Id: 7D52840002
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796152614-898467
X-HE-Meta: U2FsdGVkX18DAdXusi4U31JMA0YmEs0tLbEQvohKI6HqbmNyPZMc0G+ah1qVAuXD77cj3r0sae2JEClktrEpimZ7xk16kvVVxtjV9n4454i1zQLJE/+c4x/3x1gMDZW8IwYSJ/2kJSIEalfAUmeOhHnnHMzovX74i+7MemnZ7Z4WTWLZpnh4GfOEK8D2Yur+kf/YWzRtwZQaaFspFbGjdBiqrnIgBcCZT/ZS1ejOza1qrZBga6qvXWP9DksTsL4wSRuBSPQqgQzTSOiwWfFzY5Hz6sxl67ZL17XnAP9XlKMkM55TlCtGNh5yaMPIZBwIxjhFjmogMeJiJ0fAIR6d3uSgIPWH/90IXRqsVjnr7fJAh0huKrQAsVnpvO1C2NMcill/cKwf5NWEX8RBeh40JplSOzCfB3hLVRnTSWdBCBAWNwMTOn4jtSiNYnFwiDxNisVliB6rvtftcKAtwPFEcTPvNcpj/hkoHqB4CHQNKjF0rA+akGK1yNb3GiWMljWOCgcXg+Q1G5YLzmSptwf6f6v8HLyuaohyBIGcVpyH/x9fNZkzVOnGwYWkLe83F0TMr8QV04sF0t4QbbPCplZaaKXpXzOFdd4uFyIrt6od2DB5n/28JYV4HgBZG/aa4pKs+RZuzPTeIRpWFWGhhc3quV3pj8na7TwNVmn0vnEaCT8YXdfJwDK1rnCoopAjRu1sQSP6WqjWAhwqXSNTvP3ywCsQf9oW9b3f+ShumPzCUH4SEBZgkAugVtJSNrZBFKunjMc8NHjTe/m6neQWwyOrsRgYIlSOKbOJkmIWqj7ou0Cbyp3HN1T2ogOj/BOG5xt1kqGJ+xxX+2e2jh54xNfnQIzYHIHfYqjNtc+7WCIqqgUDzFmrX3gsyx22GbqezQN0rDZQW4R0lqBy4k7rTWrRiIBK5GVQAk321WVgTrnkzNLIib1NzH/pTsgprflnVgZmrwCnDh5jRuSm6Ywg2xk
 xr+h0bz9
 MbyLnZUQPDzkO1o1hRqVwd/ARO6wp0wOBR6rTe30p7d4UrB8SppJw8oECQjyHj3Wj4YkLeM4Ja0qhJGAzC/IYwHxpHOZIfUf/m1boiKNFJLkRuERSJHghiNzawKjg85gRyxu85wPWcgPZpN8e4tOKv1MuZxZR12i61+cicA66Fo62UMPbnG/pmIcblEJxYY/vpRSKehH2LMmzZCz+RyNDLKeGgbKrTNlQWFtVFlDbDCnupz5T4jc4J6ndf2KsvHP1uRkUsL6kvSVlyv0/nzFbxQMdMN48XN9Mb2rjpbUa1VM7nvZBV485d3QSILVJ7C2+7saiDlkYbBohSHzMaOHEl4e9Oe71bDKRvVs6obQh4pw52PraEucLl3CSaQ1s3bg58ZPprzr7ruc5R6UE9bZ5noqTaypdE4V6M2ewc7SPyOfTJvXa0TfazcSLHp0Of4h4oLI9JE5h7URrL081JDRiPfJAv39y6BB+ytJRqfTJmOQfoBZd+bJoBGNpcZHu2xPnOBfesvbAAEW4u/9o8bBk1BOcXExdRkbF1OlcysI/9eglvrAqU6JNxE3RO5YkSP6GyRFVPuKT4c/ipunf57WWufPNTzBXJmst/3gRn2gFClR6LvL6O7KRIn05qyn1J/ToQR+uQjT6l8LW7Mc5g9vap9gMLDgp5F7OKKPjy9Qvh6wGi+lmjoS8I8Qf+fRVswsy4yfUzjY9j53Ro8zlCrk96gzaX57b3XN6rrsI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both ptrace write tests fail when the kernel does not allow forced writes:

    not ok 1 write() failed

Check the permission at their entry and skip instead.  The other subtests
do not depend on it and keep running.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/mkdirty.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/tools/testing/selftests/mm/mkdirty.c b/tools/testing/selftests/mm/mkdirty.c
index 68dd447a5454..f6f50016cf5c 100644
--- a/tools/testing/selftests/mm/mkdirty.c
+++ b/tools/testing/selftests/mm/mkdirty.c
@@ -91,6 +91,11 @@ static void test_ptrace_write(void)
 
 	ksft_print_msg("[INFO] PTRACE write access\n");
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write not available\n");
+		return;
+	}
+
 	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE|MAP_ANON, -1, 0);
 	if (mem == MAP_FAILED) {
 		ksft_test_result_fail("mmap() failed\n");
@@ -128,6 +133,11 @@ static void test_ptrace_write_thp(void)
 
 	ksft_print_msg("[INFO] PTRACE write access to THP\n");
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write not available\n");
+		return;
+	}
+
 	mem = mmap_thp_range(PROT_READ, &mmap_mem, &mmap_size);
 	if (mem == MAP_FAILED)
 		return;
-- 
2.43.0


