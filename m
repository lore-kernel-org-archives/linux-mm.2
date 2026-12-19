Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86328606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 12:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7dSCvIK
Received: by kanga.kvack.org (Postfix)
	id 7F4946B05B3; Sat, 19 Dec 2026 07:53:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AAB96B05B4; Sat, 19 Dec 2026 07:53:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 695876B05B5; Sat, 19 Dec 2026 07:53:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4787E6B05B3
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 07:53:20 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C8B5B1C47DA
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:53:19 +0000 (UTC)
X-FDA: 85560723318.10.05878AD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 2D0AF1C000E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:53:18 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V7dSCvIK;
	spf=pass (imf18.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797684798;
	b=qwZ1qtVC3LAy08NKfrWkLtKgHJbPY0jpeXh2IG0JzC14LjCYTgg3BH2dJUYaveN0oQAnho
	Hhn49nQgOrCW2IB5kFd8SS10x6J3jQr0+xhaR9RHzJX0Dv+SZxvt5J/cvNK/GX3NHHbXbp
	D0UM1WWUL03ezhDbzsQw3GtCniN7Oyk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797684798;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gj3UwnqUSY1TExCF+e70qHxTsq/6OXH7r5GdFMkt1Ps=;
	b=GSPhWShqd4JiXWKuG156sUFCTBzLJ5TcohdvS7dxFbEoiWK57YzTaqWX2u1oCJtEAvKLwh
	5bfJEnseplq876mhoL1TAn87aor2Uthv3Lf8C2U/gpy4daiZ+nGeM2TBJX8t4862Yo6lrA
	d93u2AJy/HEh1lqes9atCNvjbe3y8XA=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V7dSCvIK;
	spf=pass (imf18.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76B9C43E2E;
	Sat, 19 Dec 2026 12:53:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E930A1F000DC;
	Sat, 19 Dec 2026 12:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684797;
	bh=Gj3UwnqUSY1TExCF+e70qHxTsq/6OXH7r5GdFMkt1Ps=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V7dSCvIKhAMA6CUv8b2upN8giuESTNNudpyFHORDonKdltRLjU3R8peUMC8098sS5
	 DV8LcNm1R77clvIIJ60jvi7p9svtK15GcCyir+DzMfzusKbNwdXc5W1dXIvMR9iLDI
	 9AeCEnddWzu6XNbJLntj1GFfrDTqlDkstG13g1s+NsJKlTbZRe0PhKuYmt+gNs1Jci
	 8wvo9OYLK6Ie3bhNFMoUAiKt7mK1cWIpemhPE5rq/KwNO9WOiRpwuscUVkAvUDaJwR
	 /lt0JYouy7pyd/6LCF4bKFu89+Mcq4MYokOPhAko13qfCrPr+oIEnhBJLlMjWHyYX0
	 69Y8M1qsHBxeQ==
Date: Sat, 19 Dec 2026 12:53:15 +0000
From: Harry Yoo <harry@kernel.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>, 
	Yosry Ahmed <yosry@kernel.org>
Subject: Re: [PATCH] mm: memcg: remove the redundant rcu_locked flag
Message-ID: <ayZ9uWOscnO7Xlpt@kernel.org>
References: <20261217071515.382495-1-hui.zhu@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217071515.382495-1-hui.zhu@linux.dev>
X-Stat-Signature: 39eq9i4km8mt4seuhowgbbjqgc9biixy
X-Rspam-User:
X-Rspamd-Queue-Id: 2D0AF1C000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797684798-82182
X-HE-Meta: U2FsdGVkX18V1zhr/2JHlIpegKVAzig2/AiT/u84ar5og4lgnReJfB0+XbtefYiDmAY4lcN0i2RpFpvNQEtbqOS52pb3bGTtWplDgf8EpDaPUCtEmHoPaFpnCnA688SIX7R/kzSkcp9Rj03c3UWykezwgemhgiD2jupilxhnPJmxP48zcrp1hkRxJ8i3cbJwCFh0xmp2MYchXb7ddlz2Elj94ePgMFudd4wwxeNUCagp4pH5BaAuVHib8H8xpgmM/JSD/LrNn6/72y15PCcdZehyxIEIH/cttUNXjouYsBVThLMkS/MtHKl4k78oqnueAe1KgNeyUyWSzbNiWeWKuy/omqcwvOvSSeCOwW70A6UwDdGKdBTGCG/14Ca4mWa8B4MmQVB1a01vtqK9TfDFYzqGCo1LCCogYJ5I5Lmjhdq3IJSS5eTj8g1kIWlu3FL3/LzJZgpd1lbCQoaeDn5K3s6y/PQnDOtS60nFXzau7xCogfEd6Zm/s1Zo9XRweAXYBd5zVNO3MdEIMBtnRokiIVupLAzip7WMQAZyCTkCZ4b7saZyVMHsTnX/YqokKpqzXbYET0jv5Xp8vAvC4Ojt8YiqGk1LmgeJZ5YlPg5sWan9Zx3y6WtqRPBTXOP/YQsXiuaB0+VdutHBHzCWe86N0F/G0xlwTVC2AfpdKJIL+wxizD6eT3uHm5nG9c03RVuMNp0YbTz20w7w/yFWAC3J90AFK5dpRX6oCkZmnm1fnbnxdHrwKV2mTm+3M2tOMHZUmlyA8D8uD5odAj/op7jVyQD+DKnzErC4BulDhrIszLreVMzpdia6uA5aod4gyd0xeviqH1CE8Qn1Qoc+ORh+mcaY5Vmn9EGQr22PsmrcI46D+8KJBuui1/R5m2hthlqyBZltXlAonU7Oi1Ib7uQJFhaDYqONi0OPm8EWHvQgsMTcbILN7NJFFVXz09AghqeEOnhf33RPwoW19L3E7we
 vXkdu/ip
 DTH870zWLNBNvTkERD9VnwiLNTikk/3FQhZsC8sWShpV3D4Ufw2EojACP1sVLYeT5mvzUEzhEfM77DOHzIfT3akJOk8fHTE/zuZOctjZFPhXHlfTjHuWLUNHVdfEplv58PvFlC08ym47hvJJ2rw9zpOTGPkBy38X0I+/IPgAnrlOLI1hmmYZ1WkutAG/jnfyiiQhGxjYgJ45hsMXY4h8vsLxbpW7mHRHO4Mx4rW8N+zYkr0UwBHYriOzcnRVhEC4PrGTRO/7q4yZUZaWFxGdTPq5zI/dyBLMcJ66aPccl9syKEYg8NZo+yUNKF06R84M/rxfzulT46E0ZshX0/zd7KWbil6HY4t46KLLUw+GRQ9yxMDcQOR+JNepTaoSj5rrno1QdOiU0k6ING5K0hmuttu9dhkUwcwQE1ZQRDDZPTyW9sgO3gZabejUqYc+HYhBORBzCvR8WfdYXqatm2OA5eox+ymdeh8t4im4E6z+JXYhsOWZQLtZXv1K3gdSt6/H1YP5HcTRP1Mc2cABmqwMsupBktczqDtHRHIoeb+JFzTWecZugn1dSTc2kSnHJ/w1pCypC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 03:15:15PM +0000, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> get_non_dying_memcg_start() now takes rcu_read_lock() unconditionally, so
> rcu_locked is always true and get_non_dying_memcg_end() ignores it.  Drop
> the flag from both helpers and their callers.
> 
> No functional change.
> 
> Reported-by: Yosry Ahmed <yosry@kernel.org>
> Link: https://lore.kernel.org/all/CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com/
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

