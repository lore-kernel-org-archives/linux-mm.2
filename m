Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16520606A339
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 14:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AD5wZH59
Received: by kanga.kvack.org (Postfix)
	id 1AE786B05B3; Wed, 23 Dec 2026 09:37:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 185606B05B4; Wed, 23 Dec 2026 09:37:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0035A6B05B5; Wed, 23 Dec 2026 09:36:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 88C046B05B3
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:36:59 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0C8111604DB
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:36:59 +0000 (UTC)
X-FDA: 85575499758.05.F25193E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id EDC5B80003
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:36:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AD5wZH59;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798036617;
	b=H4ljkZLtsR5jUQ40sLUH4G+iZOk8jRiC9OMB8rQv+jSpPn7t7Ya+YmCPeLhLe3JwPpiMRl
	kEZV6Tpe+t8vHCmkexW6TFfSThuAs6Gl8o8jspn3918nYXiHiFJ7gbgEdUlt1FCbJes+4N
	3FexZf3nUcH53NcYO55MtA4WGWO4JwE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798036617;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Cni7CBXPTjCVtACDkjLHqGaM64L7vfWuw8zWjbVqBxs=;
	b=6nnmyxzYJ/gxmYLzyKIibZRmJb58Zb10Lw+P06yV5cpkgEZfrGH52YIWST1rguYkAdODo3
	ZsyAzCK3EKZvRBTp4qKck48QLCy5FQ10Dj9JrCJtaYn15AKFzBaFk/KPf9y7bY0sjm7rwL
	/4AbyskQH31ue8R0BODRmocgCo8xDoI=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AD5wZH59;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 81D9E62095;
	Wed, 23 Dec 2026 14:36:55 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798036615;
	b=YcX1ulMamlD7UcXFNmOASRvorSliz8dylkfvV2rPwZhXDplUn8iwmHrWvbTYG+CqzI7b
	 Oi7+StNKW4iCCIf0nxMdL93676qBtP/Yup9IPjPGoW+ibLnxgZoGqH4pWLXPAfMqyKO1j
	 /2suHJCUKiaekJnX7jY2XaeKo+mRYv5HXlBZjHp3FQ1W5KSXIfPh4oLzX8TfECnIQa0wp
	 ArLV7kqjdzZjaXeCK+XeLQwDdSYD0DOSoVsjwYkiNid+qdVjunUARxVVjmGHUhpVUZzPj
	 QW5BfNEUTgI7N9BBvjLhnVcjmH9JfqkVYuFbW3R/b1V2hK0g2NvmMRor3K5I5Fgj1jQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798036615;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Cni7CBXPTjCVtACDkjLHqGaM64L7vfWuw8zWjbVqBxs=;
	b=M6RodivUaClfJViHWtdJ7lWh6GUukXXtT+kSIG2VuBwogyeSvLXI0Z/v9ZATCtKRbrWW
	 zgR6BBw8ves1P2PxeRZ3ZIPmfxYd9HAlIHRUG1wUirmHYRzR4FuWiAZhDlxFl+21OKgop
	 j2Ph9/GZfLuzNsnqc9Ma7s3O8f4U7k50BCGk3VduQ5bhVHVv2k9LFah1uqvzaadL3ttiI
	 jmMBMNggAoiFYYSWMwUK14YysuHQF9GLC/nVgk8cyLm5lbtuQp+EYaZDRWuuO0YM/02FX
	 peJqZNJIc6glzUGY/3C3oBncpWR1t9MrcJ9MDVNSwX7xVD+Vc9iR51UPSEH48940nTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A73E21F000DA;
	Wed, 23 Dec 2026 14:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036615;
	bh=Cni7CBXPTjCVtACDkjLHqGaM64L7vfWuw8zWjbVqBxs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AD5wZH59Fa+t81F5qh6+X7m799j4hojPqlZHxH2TXtv2OKjBx5loR3r+pxRy0xu3z
	 4Yzmmu4njBmVR/Ny47ZLDAVYDMnQyFGZbRLwDeA4B7fsX2IphbHC83yCucUEd1v780
	 FJyqvKB3eaqyQBbhPkTokRCdz0j8laA2xWM/P2luqA9AlOm2GjhrMrodxgnfATrz12
	 uGY5Oc8a5GP31UvL++ClH1tBoPPVoVAS85ZKlM5zurrzQos+a+F8Ff9vMwqxD9hAzn
	 JesTWYvLZbuYKvlMOFRiojig3JoIBPNSkd6ERW22pr17usrUMwFDKP825H4W9CAKzg
	 y8c9aNUDV6LmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 31AD456FFC;
	Wed, 23 Dec 2026 14:36:54 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 23 Dec 2026 23:36:54 +0900
Subject: [PATCH 1/2] mm: zswap: check memory.zswap.max again after
 writeback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-zswap-max-recheck-v1-1-4303ee403756@samsung.com>
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com>
In-Reply-To: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com>
To: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Joanne Koong <joannelkoong@gmail.com>, 
 =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>, 
 Hao Jia <jiahao.kernel@gmail.com>, 
 "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, pdaejun@gmail.com, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798036613; l=3821;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=gqKAN3FXtZFC+BpVqGL5uvRvaiueTmNEDPFfp/hwohQ=;
 b=j3HJ74FJLi++7hiVqJXZ5o+a/sUiSuDUpLGi6C1Fvhwlr7a51J4Hi16PjrZ7eoi/P0pV0ryty
 4cE88sADTGLAEt11SJpcmdVDdef+JEGm1gQ2cSdNH3c4y3Lq45YhLqQ
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 4yzf98d3x8zriwtmnx8n47cjoawmwzab
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: EDC5B80003
X-HE-Tag: 1798036616-242490
X-HE-Meta: U2FsdGVkX19d7veFXaZd8gzDfrt3HLUGrwDgUq1WFPVqIzm/1O/3+IPUfUvOS5HiSshETq0nFWN6q6sA0TztObA5+2744SzYKX3CZ6Q5EG/FPu7SPins7sG0SdyJK4Ox/nl4MdlZLQtmzu/AEW3PDjEO6117OlAglCanpBq++5U84LEeFULtOLHi098wkgfYhpLBo74Gd7Fj64UjH8Nw3cV0k1JlhY2uK7Lk98a27FcejIRMEdbhNv6r/kp8vd7EV9/VptdlbYpTW9zTW8QM31MKHqwEE6b0h6cijmqhEb0EZSFYYgHR4ZS5BEs72U1n7q7hDICKt7FZsl2QjctYhNx7f9KHYOZH7eeXtc3DwNpULDOWJQ/REIyB6OhgA35y+GS8XpV4MgouJP7fud7y6UzyBg6YKjI7dhGDLMGUfIsVr64Oy6yxx4o0IJDWPQc2bvZ+fUNLrTSNHEvUcgNPY73AghE3GhN/jBGs7JWCpStE5wJitLQsNQMIWu2TbeIJUuHJSeQ8sBQ1Gy4KB2KnErtCnkDex4gRiJAKgEFuWuEXKUEg/KrsLTTIsmSw6RKiVVNLpl7oca8xXigwc2OMOzjRJXBpAIXeEtRwMF/X3MwnfELerj2TNiK5XziIjKpej4DIOxYmWgYRJvUftTnZNS4uy+YNECIsUeQnsUB4JdW7vuzWam7883TApYSw1YPgLtP/LNXwd+NVzbWG4+TgmM5Kjd7kG+m8KA2DkSjgF1fkCki5gIn+pPEzZHGTAvC8XKXZ45QH8fc4n8REFogcs8fyLRETYN5LSGDFnv2YC4Vn2E0dCyhmqdjm2JdMI5V/TZGfZ6RU8QKBK3YSxGFWRqrYcp1vSxFiG3Z9RmS8g6ak0fwwZoPch+ODIBL+wHP14Y7LedSKGZ09CIz2XTNugLYEkBfj72oWglnuF3qA5zNjbcOPUATFiBoX8vVCImiyCzsXXFYQd608zssWsS1
 50yF7rta
 3wVjqQrd8IIS0EUYNXQAuq4KmuPNAJcglPA9w3/D9EQZVWO3GuWBZ/ERNAlVJfzmEeN90PFYRd2hxnJWR80sgvoRCgoiI6l/7aLgrnjMwfpR3irCUCGSB88N46iTtFV0MAf8x4d1jMjiIcZZs0zDNrAiqH69LfwLuA/gL5YZnAWeqJxKsXIkvIXDLgS88Ipuf3wR855rPCHR/y6Dxv+t2WvNJs7AN/KWNk54IKseYKc+oDiQXOUzby61FVkOsNXyRzEnzzKjWlyDq9dcqRD5oc/m+0S0MSWHkwxXYB8WYh4kyRWPvYQqTB2O8DLo8kKki2oJZIDfLnFTLm+94D2KP8HRBihs8Ovj+WljXl88FCIZodSlUQAHN4CburI1Og04jIjipHfKYAoZoJpGFMYsEHOyClYQdCVofos/8pvoJNdsEb1/AAXk/qUDOvznDkeNchZdfiir0FyPSLKxgLBTG+3/GgLC1KfolYWcY3IRsT+neLvTB8sTfmhgtQtqoxH5yyW4KdUI5/pxrXsyZWQXEMbnHr6mbXUH8lgfVMv+ckq9t8+qvFxSeAKwPb/DE6SPScX4EFFvVN1cHceGQWuPuoN+nm71XFEH46i/E/HhK//vEQUEOSYmPJVvt79Yv3nsbWh2jwMIonGsPhPWHTq6d8wRJDdKPEMEfGPxVnAQwjf1R2sLKGHgJry1UKurJXMTd533whR+eld9UDYNtnBYpcRGGmptJhBP3kYOusMjEhIh8pF6JAv23yDvL4qTsOsE/zOwO9W1k09Y5pre+PMyGhUl0s78MAe56pjlPV1/1aNa6JwY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daejun Park <daejun7.park@samsung.com>

memory.zswap.max is documented as a hard limit. But when a cgroup is at
the limit, zswap_store() stores the folio if shrink_memcg() wrote back
at least one entry. With single pages the number of entries then does
not grow. A large folio adds one entry per page, so usage can keep
growing: with a limit of 16M, reclaiming 2G of 2M folios took it to
260M.

Check the limit again after the writeback. Do it for all sizes, because
single pages can exceed the limit too, when they compress worse than the
entries they replace. That case is older than large folio support.

More folios now skip zswap at the limit: 96% of those 2M folios instead
of 75%, and single pages while a 2M folio keeps usage above the limit.

Fixes: b7c0ccdfbafd ("mm: zswap: support large folios in zswap_store()")
Suggested-by: Yosry Ahmed <yosry@kernel.org>
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Limit 16M, one node, lzo, zswap shrinker off. In all rows but the third,
half of each page is random and 2G are reclaimed.

                                                    base   patched
  2M folios, peak usage                             260M     17.1M
  128K folios, peak usage                           186M     16.1M
  4K pages, later ones compress worse, peak          34M     16.0M
  2M folios stored in zswap                          25%        4%
  256K folios stored in zswap                        46%       26%
  4K pages stored, 32 next to each 2M folio          66%       34%
  4K pages stored, 8 next to each 2M folio           40%        8%

In the thread about a zero limit, Nhat expected the excess to be bounded
and self-correcting, because the number of entries does not grow. That
does not hold for large folios. It does for 4K pages: in the third row
the base is back at the limit within the next 64M of swapout. There this
patch is stricter than what Nhat described. Checking only large folios
again would leave that peak as it is and give 66% and 52% in the last
two rows. I can send that instead.

Yosry named this second check as the simple way in that thread, but was
not sure it is worth fixing there.
https://lore.kernel.org/CAO9r8zOeR-t6PC2DutwuciVn5S4DYppEEo4Vquqt8gR4SaJ=xg@mail.gmail.com

At the limit, the second check flushes the stats again for 3 to 7% of
the 4K stores and for about half of the 128K, 256K and 2M stores. With
one reclaimer, swapping out 1.5G of 4K pages took no longer (5 runs per
kernel). I have not measured many CPUs. For the flush that is already
there, Joanne saw 0.6 ms of CPU time per store with 20 processes on 80
CPUs.

Scanning one entry per page of the folio instead of 32 would keep half
of the 2M folios in zswap. But with a limit of 64M, swapping out 1.5G of
them then takes 504 ms instead of 121 ms. That can be a separate patch.

Not changed: each concurrent store can still exceed the limit by one
folio. And after lowering the limit from 256M to 64M, usage was still
256M when another 484M of 2M folios had been swapped out.

No Cc: stable. Before commit 6f34b4126b8b ("mm/zswap: support batch
writeback in shrink_memcg()") in v7.3, one call wrote back a single
entry per node, so this check would reject most large folios at the
limit there.
---
 mm/zswap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index cbaf928f869a..033f72840879 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1636,7 +1636,7 @@ bool zswap_store(struct folio *folio)
 	objcg = get_obj_cgroup_from_folio(folio);
 	if (objcg && !obj_cgroup_may_zswap(objcg)) {
 		memcg = get_mem_cgroup_from_objcg(objcg);
-		if (shrink_memcg(memcg)) {
+		if (shrink_memcg(memcg) || !obj_cgroup_may_zswap(objcg)) {
 			mem_cgroup_put(memcg);
 			goto put_objcg;
 		}

-- 
2.43.0



