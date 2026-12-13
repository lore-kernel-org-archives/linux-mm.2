Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51E80606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 18:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GInwpBAb
Received: by kanga.kvack.org (Postfix)
	id 2F20F6B00EF; Sun, 13 Dec 2026 13:16:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A17F6B05B1; Sun, 13 Dec 2026 13:16:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 169EC6B05B2; Sun, 13 Dec 2026 13:16:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D62996B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:16:48 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C17038016E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:16:41 +0000 (UTC)
X-FDA: 85539765402.19.7483CE4
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	by imf11.hostedemail.com (Postfix) with ESMTP id 1B7D040009
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:16:39 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GInwpBAb;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.47 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797185800;
	b=X6O33mDdoiyWXgyEAi+jUJ/UaRH/RUnYisKE+oCVfjv7S/1tNmkGcS4bO0sdoOi/rj19Xo
	+BQvvfhCFjW9/rPfyd2adteZMqWoI7VnwUvxVii94NURKvVJN0BY+WJ0FuFScCdpEPJRbq
	oJbNXxipj+OzphxWM2toVORZWaBOtOQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797185800;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Qr+ndVRWUN650SlZ2lJj02SHj8a1Ur5JjM/0Jj+G/do=;
	b=UHCwnG24Jd9CAJ5X2Pe1V9soiHEOaJg/AE52DWM/1S3PpN2JMG6nFtCzprf/+iWUzkPGuj
	AFcQr3XD3QGAgc3fYBTs+L/tKlYZOEeKyBloG4uzJjuIlbr9i9vpqJ7vqPhadPz60NRZW6
	OGPOxP1DUkmiX+XGz3/LyRFd8boQScU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GInwpBAb;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.47 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c521de65d01so424131966b.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797185798; x=1797790598; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qr+ndVRWUN650SlZ2lJj02SHj8a1Ur5JjM/0Jj+G/do=;
        b=GInwpBAbsVQadUIOVC/u9+e/dOamhQZKnO/BFfjX8DDCSWDmyE6IKG2ECdXyB1yRur
         B/+XDTt1vicnRXhiPwfGejiCPe0FZbcKqlShgMEcFGDADmB+RvRxn0d6Jf5yqUdKHW+I
         xOP2WP3hDoYXJamh/G7l0T3rJC+MH5HxUkCSQFqIVg/AVVTU9KFuo9Mu2xGkiTbXETFK
         Z6MwJn0LzivICrZYmgIkGWT0R0ZL0faWx4oQpkOMdFo9pfDRsJAf/RNNCQfsac+YLKEK
         U++llw9U9V4KCscsEoMrg3j0vO6xdcs/2orCKRUo+nM0N8cHjQhYBi8nobdbn+PRxwKM
         e/Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797185798; x=1797790598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qr+ndVRWUN650SlZ2lJj02SHj8a1Ur5JjM/0Jj+G/do=;
        b=anhAWOvMw8q0aso/Le2NVC12JVeUOKmMTVCQB39qkePnKB6uWFmjrsPI8UdQRLyTRS
         AfU0IJtNhissn2sJ4E18UV7rmVJTOJul5MRFkrcuAqXDeDnMIzB11z4y5Wo6LAGh44cg
         kK79ckrGvR4wE6PP/k86r360l8Tmi0pRRYtopTmGDh6XOgF1Om6UHZkHAyrT49IOTTA3
         szrpCELOBzIVPePxGwgnTghAh1qSejCCpUMJ7raFwoL5JZmBDL27fb3U9vf36f46LKQp
         OPUc2Fwnbo96siq+sXg4H/l640MXYFjYfY8iRoMHfvEDU726hfbNrFwpUzeu2vOZZP3T
         Q+dA==
X-Gm-Message-State: AB4q+uGM1uD/jztqlP3ia9msvftXKSY3403kYDceWXxWn+Jh/s/KjOHL
	M+cnSSf/zCQrC1ZesyWOoUpoP34cV1l+INMe88jnrqPUYAvs+UHppiFiAcy3wg==
X-Gm-Gg: AZFdTZcA+FcKPhYspjkqdJMp0rTS8k1k5w0bxz64hSyhm5k0SL3jTbYhPmJ93iZzQWH
	iQn8g5L96mqEAFhwSA9qe6G76jmjrKE3AhY+LNP/+WOxpOXb5+WITKlyqzvgcw9y0tiqJ4AE8AO
	RXFut4KFuPeJFLC2RltrdmSMtODXXrrLlKki/Hff0Bu72upUgGLBJgz+hnmN6TOc+Nn9qJ7sX10
	dgiv3vhnSFC0PWYnXsdLhuxIJaf9EL8+ArvbxDd2RzySJIdiKIrxYaFBZz1WjvCinj1JhBCb9an
	irycLExAe9CBjyGWRqk8PASg2oc+wNr5aT4GWsHbg/wWTlbyTpj8iucTBV3uyM8akRWYKiq+RK0
	xL5Z1Z4+b4FkGVXZv82lgF5kxgbEdiRR0OyV10Z01e3rRblE3dtx7WONJDiAhb7aHbLRUhXqvW/
	H/IOr0rKFy5smz+FlSdDP1rJvUk1KW8iu2xv72wXwZFWCeGFF4bPVWEw0RTSBp7ik08n/WVL/1l
	EcBGHe83nIlGzhX1GkJGRTyXNVIt9HYhIp0Dmgs/GYc9LqUJpDk8/996zqhbcNsIlBWGrIMWqjz
	akJ+wlMcxvsJqU6CLuwk/bWqjRuZ0tb/kTfV82g9RA==
X-Received: by 2002:a17:907:3d8c:b0:c46:7645:861 with SMTP id a640c23a62f3a-c55ed9572b8mr281463466b.7.1797185798485;
        Sun, 13 Dec 2026 10:16:38 -0800 (PST)
Received: from localhost.localdomain ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f6csm87358866b.26.2026.12.13.10.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:16:37 -0800 (PST)
From: "Uladzislau Rezki (Sony)" <urezki@gmail.com>
To: linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baoquan He <baoquan.he@linux.dev>,
	LKML <linux-kernel@vger.kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	David Hildenbrand <david@kernel.org>
Subject: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
Date: Sun, 13 Dec 2026 19:16:35 +0100
Message-ID: <20261213181635.2596444-1-urezki@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1B7D040009
X-Stat-Signature: k4mrcxab4hfec6iutxzxts9f63eoafne
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797185799-441508
X-HE-Meta: U2FsdGVkX19Hi2WzJJEAthUGeM6M6f7OY/Db+F3TqjXc5Nbpx28IYCoU9I8HKY4DXbysRM98JyYaVA37+OP5JtcG1Acy9azt/Cui4XcZpPLAphoszQ3yn49Zh2qEGlvQ1HJkk2tY8dIz0tKQ01+0NT7Rkn5L9XbOW8dnEsYgHdr7iU11a1s4JSOGQ9ijbBKS4Dtz2NbOdZ57ZuT61trgf3Sjl+Dh6nPN08uJ3lUxsbPBSP6hIjbdw7Ec5oZ3WNHg36TP8Cx5QKfanujSVhKc/voeJ//T3EXy+ioXUSbgvlvou6t3WRh3o5A3AVCs55DnBB6F3w5/aG+Vad9SrZNyLYYizokwEDg+x/SiaS1HdvPO2EUjMRnMC+sNKeQ9Q61iWrRiv5zrCl9Y9h26kRMvyZ8hyPXg1P5b8hp9cx3LvNMimOl/Ml+8rMivSE+t5Q+cQIj8J90IGI7QNRaKQ/XcFG5PoF8N0kNV02nsvAKWqZWBtQkvxHF1HHfgiUakqavfs5vE7djUA+lg7UiCs6WQoIAjMh+oKwVfruBpdOmp77/lApeFoFyXh5AxSR3ngXeFzMNZi9ipnMaaqmq4IMJUjuIqc3fLs+4A4b3GKokwQyqCW++vVhUJX3szhRRM0DxQEk4rbEfVSteA468j8GhOnTH1vc+5kmUj04SEVp7ZwvAjBplQK/6onF4CQ1SsUP1EMqwmXWSqUyaRHKnM39lA2/gJy3i5ktfGjN9THXm0aLqnh4sQP6xmLioz7fPwIr/4nv594ArIkxbRYNvoVI1WF2M/z0v7rAfw0KFtyHDtKmCoKyURZJFgoFbvsDtKuLweBJ22fmE8T6uXX3750nt3/TxPvO/Eo1aEtKlOZyG76TPbi8H0A7k/uRaeb+0yNzb+V4pvuSREw4kVKoU8jy89gKQHYhH+3auMmI0dnYF3vUZGcvGSLIgH7PGog2fEdSFqlAA6fgwBr99f1mQlA5t
 1YSjxpyb
 5Vvhmif9SZSEeWJiH6EC3syMwtUG9DfmJYW629M57vgbQLj7u9NQUsVpkRqnXEAFpuzTmUp2scl2DxBOnOAoA4X5F7lSJjf8mDbElBF4jU1KhDcgmSvfxY7u0bBwsXUMYFRXQLcD5857uI40PhloEeAGxWCrUzZa7f2JpykjH1xbMsr48jrjTmA0bngx7c4FadAWuoDaoCCmzCloV3RFUuqbkFvFBE2EvW+G/xiFkXGFCI0YrDxQvKg2MnFq1V2ODM5xCcfIHR6B5FmwcM5iaFNX6u5i3QO9oSeprhnFSYz61U7zYK7Df2ULmtl0MtN0qXAYjNGCMo0V5sW0AIZc9NpBFPLGp/GtIx1huDQwcfj9jPYxIBGw32vrX9VEA1ieC5VG+yCjoAaRDC6UJXOxvZa9xZf8jRHw/BekGAVggsL4ObbRvvPK7U/1EE6HmwYIcUdtmkVGO7bcVO0RdLOulRHdwlnG5ks/OlXsR7iUw9NNKWyzlxqUiA5mKTOluPXYAUhP1+I5xecvUUx3rDurQZL2Zq9PlP0MOdva9O6I2mn5Krkqn0k5BU8Xjt6gxb58oIlDGddB7he/oZ0yvnlANTT8mBfywEAo6n3MC6apWP8Kog8mXtIzaBSLqMN64QWSHpPY8MMmBEe8C2NFdSId2pA4AHR34cXTd8ZTPM8XigeOP/DZn0t4bZIbN/4fkeGfYSAt4Xij+cNqMVvE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__vmap_pages_range() may fail during installing PTEs. When
__GFP_NOFAIL is specified, the attempt is retried without
clearing the PTEs left in the previous attempt.

The problem is that, next attempt will trigger a kernel splat
if PTEs have been partially installed within the mapping range,
the __vmap_pages_range() fails and the retry loop never makes
progress.

This can be reproduced with a map fault injection:

<snip>
...
WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
CPU: 33 PID: 2091 Comm: vmalloc_test/36
...
<snip>

Fix this by calling vunmap_range() to clear the mapping, flush
the caches and TLB before retrying.

Cc: David Hildenbrand <david@kernel.org>
Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
---
 mm/vmalloc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index aeb1cd4a5385..ff04b4581dc4 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4153,8 +4153,11 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 	do {
 		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
 				page_shift, nested_gfp);
-		if (nofail && (ret < 0))
+		if (nofail && (ret < 0)) {
+			/* Remove PTEs before next repeat. */
+			vunmap_range(addr, addr + size);
 			schedule_timeout_uninterruptible(1);
+		}
 	} while (nofail && (ret < 0));
 	memalloc_restore_scope(flags);
 
-- 
2.47.3


