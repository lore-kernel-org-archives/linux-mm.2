Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63C6A606A659
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 18:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgtP10fV
Received: by kanga.kvack.org (Postfix)
	id 11D4C6B05B0; Mon, 21 Dec 2026 13:07:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CD906B05B1; Mon, 21 Dec 2026 13:07:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED7136B05B2; Mon, 21 Dec 2026 13:07:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BA13F6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:07:46 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4B30641672
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:07:45 +0000 (UTC)
X-FDA: 85568773290.06.D7471A3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 1CB7CC001C
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:07:42 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mgtP10fV;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of devnull+peder.bergan.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+peder.bergan.gmail.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797876463;
	b=pJa1yvPOAMkDxEiUCqTb/YosF1XGl6yKgrTnkRBxkj4ACZ2FRoVUGauAqfy7CBt95oLGpG
	nYaL51KD57bn0XZNKU7ghP+hTQAkJx9ANcqgEUMssGC5lnmBWtIXRy5ij0pp0riDZczbbc
	QP+B3NG4gcp0NJ6FKGu+YpmDX3HT+44=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797876463;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=x7sBYaZvv8qFh9Uiph9mILM/Nwrv7dJvER85x06FHks=;
	b=gspu4vJykwxb68roPJG6xxT0vONvAlxUZaf1IhctM7TXQPLT8p5i2gMw13Vn67UIpX7O0g
	1m6zqUUvtl0anOcJk30bOVonS+Y/TUJLj/V1UBxUSyfGSJ9ioUJJSaQHjoD4pzr4O731YF
	UXvwiimsnEtRDYAT9Tjd6MwUAodYkFA=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mgtP10fV;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of devnull+peder.bergan.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+peder.bergan.gmail.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8F74C60F9E;
	Mon, 21 Dec 2026 18:07:42 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797876462;
	b=E1r4oeaye4iwi2CVCTSGoHBTvvRtIzA6IT4E5O0XH4TYw0dJW71rpG+bHa1YrTaGvwg9
	 d9eNQm/6reE09iwW7SVm+66VL8MgUQYgaWmBuHR0NYl3U7WzeEg9ZfHxMZrsHR8wBqInc
	 mmw1cpmzhlxZfEy5Z3K/56zxrqK0jqxQh7sZpJQL/YmbM/NB1xsT1U0Pfo4QZgGCvQ8OS
	 ui2UrsEz6qVQVdQE4FL5h/EEyQkw04t8dIYgEGu0Gjd8WbeIpfR3O0yHB0SVVF6E7pgSL
	 LvQu1rP2bGGQrXP0HobahX+vHuHF7/iEEBpfAbHRWGLWQgMShJSetRydgs/JBMqB9Ww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797876462;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x7sBYaZvv8qFh9Uiph9mILM/Nwrv7dJvER85x06FHks=;
	b=26566Hp+toH5PciJUMlferE5nF4lKnIxkgtTWoaCDz3B7OLD061QfKF60i1ji8qDvJPa
	 AkyE+AwyVR6vvEaR/pFGme5530ZrfvE0qDwQusEbhLvlCHSYsdkppPqdKnAoc5q6ngbCe
	 iGqV/eG6/X9qg51ZHr63jCBpJzsXhZAnA8C6790qzVg5sD9CWedGoPdjdeM9PGNFPYxgN
	 H1EU9LQEkvYSr79l0N9gAHbIkoxFmLlylEnLWB+lGLkMqpo1t/clAgauiy1I6uyJFb0Ue
	 Fb/8rZvnuBFkYCY+T6mBLZ0VsU5KHNXBvWxC8tywpuAf11bhA3WAdEQZL4VlS1h6OOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CBE141F000D9;
	Mon, 21 Dec 2026 18:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797876462;
	bh=x7sBYaZvv8qFh9Uiph9mILM/Nwrv7dJvER85x06FHks=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mgtP10fVAF+CD4EOCGugPQJGtD9XhNG+XVgbQXJsIY9demr6yD4rF9WAZSxSkvEv9
	 x/zXlneYMpW8hhiT31fH0OTOc5mvNStG5jX4mtUtkRRXcvLa8+02tupHVQHUt5h2H+
	 r1bxsTlDj6fk1/h+DElApKUVnMDMHC01Jqer99qTfO4ONan0t7o+0yzIdj9O2JzGWO
	 gaNAArbUy6a1QauD57aZ3lBGB+3QVpQbgS/JRRXBReY4RgwQWAKAyKT/8eySJpQ3qc
	 KQVOkfdEITjaDF7xISgiR9cZQcsF8MsQVithZQOMRHtEQMMbcXJG9OU6Yd5iYtR3DS
	 U8ET50V5lVFrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5EC68563E5;
	Mon, 21 Dec 2026 18:07:41 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 19:07:33 +0100
Subject: [PATCH] mm/readahead: skip read_pages() on cache hits with no
 pending I/O
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-perf-readahead-empty-batch-v1-1-70940599ad55@gmail.com>
X-B4-Tracking: v=1; b=H4sIAORqKWsC/yWNwQrDIBBEfyXsuUvV0BT6K6UHNWu1oJXVhJaQf
 6+ml4E3DG82KMSBCtyGDZjWUMI7NZCnAazX6UkY5saghJqkUhIzsUMmPWvfAinm+kWjq/U4KjJ
 iupjraAU0QWZy4XPI748/l8W8yNZu7AujC6FhnazvVcfz6grGePzAvv8A6FtJnqEAAAA=
X-Change-ID: 20261221-perf-readahead-empty-batch-32eb065b73c0
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797876461; l=2655;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=2C20SLVKKqpTXsA/1TJoEfQF1GIOuV4NtUIP8VsEnS8=;
 b=VQJBAT21Wj5mqQlvu32vOkBj9JFOf9Di4Y629qwM36Ye9FwoFnMjEh1Qm1957lvnLATSmkQ7N
 H45km5lDN5mCHU5eqW9+hMDyKIHMNagiK6AoCgNQ5pm+EnROlxdUjYR
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 1CB7CC001C
X-Stat-Signature: ndxq9gwi1hrp8zik1y4myjomikae33qh
X-Rspam-User:
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797876462-536852
X-HE-Meta: U2FsdGVkX19vv2Z7QbeVEI2fQNSg4rdNr7OZIbu7AhtgbhKIYeRf/UUW6icUvSBgxsmkdQ4TAJm1Mt28/dIeS45QAJzKKVa9FrPyDY+Q87aJ5jZJjHPHwAa9SgYFsJjDwZ1s17Zra5ZyUxneJueFtn7njmg9KJ4ZeqL4es/XtVdkgGbTpAtEcqpCTgQaixvX4AQP1fNb/1fC52PRsj73zKz6uBSSUvBX0ushZj2bDcVqUy2OE1+w1lNQFGM+v8YO8V23/CQI+nhx1TvBscxaHf6QWCxGyfxzr3vU0927sc3andX4spIn68u1JkDK2fAC4IG7yAH8zMuwHpEorB6Ak9eheKFLf7+OfiDvz/6/JO+b0rJrZO8piZ9z/wCLwuLaCard3Ofai70e1/rGFCIF+wPj9ipoKt78RIEoQY3sDxAUfoXF/Ae209qHQUogumPp/t0THI6ZdRmJNDFP7dG0gKcK/WVkK6w1S69m7X3JIvVeVnNnxl1/4rWBY7py59tb3zohF/clwVjVy2G4Rjmmu2Gic680ob+yK42GHBQNW9CE8lZtdM/rA3x2VlfDgv0lgjNju1JGnyx81Sh7RAvleQWshY6fFTAjGAsceRHVyovigCp27tKVxpHPI3wrY/ckUP3nN/cPJjCqgcN62AAZvIr1QIwRVvW+y1+o8kjKlxzs9YPA7m5nfG4cH/P15qZ/6NpnVnIk2wVPqvY7VEAxdJEAtHIE6OweglapEtwZ0dOYuQwzVg6ddkLQepnfc0Vbm79Vmo+/SoF7FOZAIiklgi1ILOsRPQQIq2JjS0QA+6qrsd+ZEHrB7MyqJLBOC1uZszvdyljvzLlsbSWu/r+i4Cs/hJ5zfM6iYzZhbTnCN8dqoq5YiJIYSxG7Uyq/+v7PIsO1YsRmTYrcr88ryPWLNC1Y+XAYOPkKVPdJWh3g1AzEliy0+6F6XO3zSA12hKsV5TNGTDoweH9s+wx4ox7
 TBt7r4ob
 UFKbIRx0r2K0z1C8PD36obar6xb5Q9/l8CkEobxiHAeYBBdnR1SD91NwONTDOVUyErUBz0qBuggemdciUzHTWGE7z22pF9Oc6vYG9vALr0+1xRzxZg6ywT3+xYelCZVF/AgLPE6KPCDgyQc3hJJUBxvf9OkRMSmteb8hfImp/E5FbkbJTD30EaXraqryd/kYy2LGsHE3SbT+m7As5dqTBAuOrTEfL5WWkbu15uVWDqXzPjzdks/8ZC2VdUMcZPssdEepNRH1kbPbiDCgPyYEhRbsKpZQuwotDeDJ2QiGK9hXa3xp3+e6Kz7u/vuWFmjg4x905M4K0ZEtSajmm8RDZczxZotaL3SufUa5KEfNas4Sx+KKMxH+9j+muxc9z4hEIKUjUh+6ZF2GEygDH1hSmxUrZKDL9xPyNjRseYR0AtCirFy445qUYp21CrDkZ3Vf2NNlzy7IF1ckh+S5z7BxQ0P7Luu5qIaKqetRV8bwHy6IJp5ilq/IlOUmZMrzj6Sf50W6oCLt1wZ9YW93rVX3DV9qSKjx9AW6FljAiLHG+Vtbtv8mRvChZAKne4XBEl55VSl4zsBk7lLozkwnYxg233VpRdJ9VS56Zj2nAOs+6rkcUqRJzOmjKravO8oWOlzNx9PdzTP6Fwe8X/tPJqgMZXXjne4EtsrctaeqNRXDnAIfwblYe0YQBlaMsSK43tO20AoWK0Z153/Th8EnnnaFiasst3kYZW68XcrlVf+uxfNB5VBo8Zs5fbJ0wRbmo5x/dDlZeWX6Af8+JmsZqUZYbQZnbZViC91PfxPuOwF7otxD7gvuWZzsEIhdKXgLAowznGn9Nvoe0LiCSHPlnSGBn03VE4jPDpecVBH4igwTQJWl/6BWniycJKtZSpusaktEpgmN7+R+iFJGZ2gwl10cMLWkk+57me8b7exFzvJThYGYvwpwcDyZ2EF7LTBvlWG9wG0lm5Qh2ysO+SCK9oiDSWFFbErqq
 aqBjQ4tX
 E6kPDAnlkUQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peder Bergan <peder.bergan@gmail.com>

On a cache hit, page_cache_ra_unbounded() calls read_pages() to
submit any folios accumulated before the hit. For a run of cached
pages, only the first hit can have anything to submit.

read_pages() already returns early for an empty batch, but both GCC
and Clang kept it out of line and set up its stack frame before
checking the count. Check readahead_count() at the cache hit too.
This avoids 32 empty calls in the loop for a fully cached 128 KiB
request with 4 KiB folios.

I timed repeated POSIX_FADV_WILLNEED calls on a fully cached ext4
file in x86-64 KVM guests on a Ryzen 7 9800X3D. Median reductions in
elapsed time per call across paired boots were

                         128 KiB     2 MiB
  GCC 16.2                 16.6%     18.0%
  Clang 23.1               11.2%     16.8%
  Clang 23.1 ThinLTO        4.7%     11.5%

With GCC the median time per 128 KiB call fell from 203 to 170 ns.
A hit that does flush a batch now tests the count twice. In a
follow-up test with 64-page requests, alternating cached and missing
pages took 0.4% longer on ext4 with Clang. A cached second half took
0.7% longer on ext2 with Clang ThinLTO.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
I used a single vCPU and 4 KiB pages on a7074f67f842. I set
read_ahead_kb to 2048 on the RAM disk backing ext4, read an 8 MiB
file into cache and timed advice starting at offset zero. I took
the median of seven batches per boot after one warmup batch, with
8000 calls per batch at 128 KiB and 727 at 2 MiB. I balanced boot
order on each host CPU across 20 pairs per compiler and 12 for ThinLTO.
The first two builds used frame pointers. The ThinLTO build also
changed other settings, including ORC unwinding and preemption.

Replaying MADV_WILLNEED over 47 cached LibreOffice files on an
NVMe-backed ext4 guest disk took 67 us before and 51 us after with
GCC.
---
 mm/readahead.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/readahead.c b/mm/readahead.c
index 6e5563290287ed..a0cf0dada3d039 100644
--- a/mm/readahead.c
+++ b/mm/readahead.c
@@ -279,7 +279,8 @@ void page_cache_ra_unbounded(struct readahead_control *ractl,
 			 * have a stable reference to this page, and it's
 			 * not worth getting one just for that.
 			 */
-			read_pages(ractl);
+			if (readahead_count(ractl))
+				read_pages(ractl);
 			ractl->_index += min_nrpages;
 			i = ractl->_index - index;
 			continue;

---
base-commit: a7074f67f842e58e67310f62c9c6cf7f575798ec
change-id: 20261221-perf-readahead-empty-batch-32eb065b73c0

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>



