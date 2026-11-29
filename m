Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC712606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Max70Lsm
Received: by kanga.kvack.org (Postfix)
	id E289B6B05B4; Sun, 29 Nov 2026 05:26:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E001D6B05B8; Sun, 29 Nov 2026 05:26:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D160F6B05BA; Sun, 29 Nov 2026 05:26:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A4D636B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:26:52 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0871C405CB
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:26:52 +0000 (UTC)
X-FDA: 85487778264.01.5BE7693
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 44D63180005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:26:50 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Max70Lsm;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795948010;
	b=SOCMjycZ1SyJdV5KuczhwKHl76Elu1Jt+/73yM44vYq/pp7/53p2BlhX8q7ZPfDtqEHWhl
	104/4N5kUjHeaF1nZI/o/u9YGgrRbzBIaRELTOSNXedzG3olmcjySTFFa8V1ZdshFbathZ
	wO34ML0KM7rBj81fjc7EiM2fGSQAMbo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795948010;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L/id5HtatLSmWhxfDhGs06RdiqG3/L9bd0jNfjwoQGA=;
	b=zCPSU219MhNsZP3LnfG6Csk/h/8G+fhiXNi1hNgrFxZTF8llgTp/j4ZueU0A4N0/lGFXVn
	+ibBguFAfl5DuSre7iQlyO6ll8r8jyYVtCzknY38tSypGRN/PblLTSVaznjQhGNcdU73ms
	6JCX17U5cwnQT3wjpb5I0XFMO50W7JM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Max70Lsm;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BE59C60E0A;
	Sun, 29 Nov 2026 10:26:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099A61F00897;
	Sun, 29 Nov 2026 10:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795948009;
	bh=L/id5HtatLSmWhxfDhGs06RdiqG3/L9bd0jNfjwoQGA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Max70LsmSzU7/Foet3uTuw9dWyqL16L38y+M2l0v2MKH3cpP63gyI5lP6r7wmWjn9
	 J6dsOT1Nt0iM8dvk54omqrXxF3lSeWmWRyprERZq5x4ie11DlvS2VIFPhq5+z9PfYu
	 AbLwfLhRRjzw54rjaqSjiNXw5ZkUiA5zzYeTpKgaw9RGlWqt9kHJAkLv2Zkw3y4nPO
	 bQzpWBmRGBtJxR3h9bZpqu4YMrULdXeFxp8ApdK4DjKmARpwvoWWHBdpXZa047prwd
	 6qqEKe5r7Yrbaj64gveVm2JopaNHpqNzbSuk3ehli/j6SLtw1TrVh++M5sLIWqlCSQ
	 MaVOJHWEe+8Ew==
Message-ID: <8110fabe-e16e-4528-9ce6-d6560185818c@kernel.org>
Date: Sun, 29 Nov 2026 11:26:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mempolicy: remove unused mm argument in lookup_node()
To: Hongfu Li <hongfu.li@linux.dev>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Hongfu Li <lihongfu@kylinos.cn>
References: <20261127-for-mempolicy-arg-v1-1-525295a1b31a@kylinos.cn>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127-for-mempolicy-arg-v1-1-525295a1b31a@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 44D63180005
X-Stat-Signature: shxdptz1mbpcxyg61m4rk8mq4m9m6ks9
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795948010-494738
X-HE-Meta: U2FsdGVkX18exjM1HW9SmPLA3hlKBSz+YGSCBZhxjUYNjEjNl4YFRc9mcscTxB40sL/8hddRRDTYKcvCuObN2ruDNOGFk9SrH7ZPbmFsnKE3Haj2XGYT7xY/RIgUZKu9uHt18Qb03nMVhnADFTUnIgwdqcTXAVYy2zOfJ3zXZNS8t7qeeaPPaFoZ4ta9+87F6w3vnl+MYrdqIKzm8YDxT3JJYCOKbyKN2KhFiJzRJKeS06oSRDvAAvcuFOgHaPTzSmHsYpiG4NsgrOGbb7uHTqSShBSxO+P6Xs83VB4F8GwqrJaWa1ZOYEnolm3FJ30pioDEI1NwNjeLETVxv3nIQO/3iuol3TW5OXnqWQmzlbgd/Ik4vx4Fmdi2SVnkHyJmgcbqxXRbXZVwL2OQoHQLdXKMXoQDsOEKO2cymK6ng86pNvGvNAI2A+7KzNJ57WKuAc7XUc/w9xj/3A1eM7/rW0zVIglsc0AsenhWBJ0cni9BA4JH24wWnp9oq33zr/dDZBGrKNxY6mMBUsi0vLqilRleCo/ypDI4AmofpfkBjyqTt//psgwWUVHHZvEOsibzwGm/bgfpTZW/kzfXCihq9Hq/ItXJ9IjH5r4X+QXS3falkejQhXPpdSt8RNnkwjHSTmiU/tPBDBQvH/0yDnqUMW/7blRZ6Wm0xgKK3WZpM7i/CJEn0X1LkJZbqWwPoVi2kCZEGFfO0evFOxekUFnA833rVamZ9938UjD9jmtqD+J/KCiMOScaw4Mu6Y+SsFbudi8Pod5BSPcw0QaWyn85Gnb+EXXKfuiNL93sIRHx1juH2f78NRYXQEHhfp3WMjn/l5c01HEdxnzvV3Cczu26Dq7QJrS+iRIpB/FTuAK89MPwxiL+2jVI7cbveBl17ztXfmEiplBjXEFdkhQx1h5gA4HcD+JsKOVpGJ4dV8hxZiYtIr+fGUFQxzn+pmb5ClMphGORUqaTUthsIqLWERJ
 1YPD2MNa
 48x6zzkRCvaNIgaBEs1b/7V5tF9t+MR0IrurOfNXH7/i25QFTSMZgvC4txcBzYRw/WPUx9U4FOST/GtLJouWG+MK04CsK77PAQ1Qdicf22FQ1cQFqHw8hWbumpAR9aBrAFaJC84M6l4Yy9L96gtmntMZ8GsUJl5dIBl5l/v9HDG0zKoCWsoj3C2s2FqEnoBz4HMUJ83IhGJF6saXk42nA65ayGLgbXK6W8wFMYLlZ4HaaEWndhhViY/b9nHeiUNGkPMduDFeP9KaiVTNqqXOYRl3EjQLro1N+VIsxiV2e3tHFPlhW34C7/yfIHMIYThcxGDZcgdKHCg6eQhc0ILjP0NfztLvthYDPWLLW7K750ak3+JRgNiPmKP6Jcf0E/zqEuP/snbl5GDJ2PnVRJs6vejHgI3Rs8VNgjCgYwkDg+v6VNN44ukkPVRfOM287JWKHDOarHeS0va32pj3dbnUlIv4/dXTfqyKXLReD42lr8zoPNyranij24czuty3DYTqRJ4YuXyKqh//8bRHXhOohO+65xzrji8tNBz4UvkIQmzWUnUiTCmnOqzOKA7TgS2qFRaVM9+h0/h8OXpe1l1fHFOLGr7QndAWvzEhUiN/qnfxBQlDDeMwJsJn8EA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 11:35, Hongfu Li wrote:
> From: Hongfu Li <lihongfu@kylinos.cn>
> 
> The mm argument of lookup_node() has been unused since commit
> f728b9c48d56 ("mm: change lookup_node() to use get_user_pages_fast()"),
> which replaced get_user_pages_locked() with get_user_pages_fast() and
> dropped the mmap_read_unlock(mm) that was the only user of the argument.
> 
> Drop the parameter and update the call site in do_get_mempolicy().
> No functional change.
> 
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

Thanks, I'll pick this soon.

-- 
Cheers,

David

