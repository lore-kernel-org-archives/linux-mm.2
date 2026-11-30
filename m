Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35262606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 08:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=TkTTLF1g
Received: by kanga.kvack.org (Postfix)
	id 50C806B05B2; Mon, 30 Nov 2026 03:11:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BCEC6B05B3; Mon, 30 Nov 2026 03:11:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D25E6B05B4; Mon, 30 Nov 2026 03:11:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 188396B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:11:46 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C12A2A0996
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:11:44 +0000 (UTC)
X-FDA: 85491066528.27.47B8D97
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	by imf23.hostedemail.com (Postfix) with ESMTP id 37661140007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:11:39 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=TkTTLF1g;
	spf=pass (imf23.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796026302;
	b=NRXNED9jhsXhUUkc4QjKf1GQ/s36AdEHtssRbLl8qrqcIExGqX0M9feVqQEQmALGfzXJag
	Iu+fhOkxyiU5kR9oSs8jOc/t/J3ZVUGviFbwrhRqnn5JL5LdC41I22FfRv5My71vjqJXl8
	4HkCWseeB3m9likpYXnTXyRx0jDAVXA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796026302;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=beuhqKgVsN+a3sloeghmcyIPNkfWxpbeGIHQp6hZbTQ=;
	b=TgGxhVJtP7KxgQf5IqJ5YbDQnfxf0rNkqBnYzgwXj2BOlHnMyZDxsMRuvW+4hbMMTPfDNS
	4n3Mn68AWv7z/wH4tlgYlNAnk36Qt3TJTH4/+kOuZSuPBGWGXZIGM8nthIYQ9dPd8qkLAf
	CGgSjhn+FxkccWzRA2zeOaqFLt9YZQg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=TkTTLF1g;
	spf=pass (imf23.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796026295; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=beuhqKgVsN+a3sloeghmcyIPNkfWxpbeGIHQp6hZbTQ=;
	b=TkTTLF1gF+cPHQHMxb+FvfmoP0o48xpN9pYv1+rKJuPOJYSAJmDLRGpSv5RuLUNqtqGlxElPhBi1n5qPSQ8H09+Q9hdkxI8MdFTkrO0AiYXyhxAdmNEedTpnzYxYjDFaRwozkEdVXr6Wz8DQ3XIhh8iL2SdGwTVIR752f0Inxtg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R321e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XFhK3O3_1796026293;
Received: from 30.74.144.138(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XFhK3O3_1796026293 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 16:11:34 +0800
Message-ID: <0f23727a-400f-44b6-8932-e06179b34ae6@linux.alibaba.com>
Date: Mon, 30 Nov 2026 16:11:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
To: Zhenwen Liang <zhenwenliang@google.com>,
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org,
 Lorenzo Stoakes <ljs@kernel.org>
References: <20261129125223.1182465-1-zhenwenliang@google.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129125223.1182465-1-zhenwenliang@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 37661140007
X-Stat-Signature: pe16sz4hfb18euxy11juirmthnz9f6ni
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796026299-371350
X-HE-Meta: U2FsdGVkX1/GoStlcvQlRJbo6yuNU/SUvk1ro3YCvaEghbyNLnVvoboJZq33JhD6Sx1ZftkZxPI+0Slp5/F/H9C8v0fS0LuYl55S62JlDW+JmHrWvpZJ8iw2+smKLKWPxFDcewpo4igNNcuyJ0L5MX2Kc8MNVqnk+/sNfoYHuGESJfBTocJ7ARz+E8CiFCt1SjV5x6y3jffWlczJxIQyG24K61rRGPbAPy25aNxTuEODipOrCq2GFrcxKyzVdA758wMuImnXLkAJVz8B7qxgLQkRIyy98v8dg97s+OIfyfvyiyl1GLZ93v8dvImksPzQS+K+kzRODw8UN5thkVW0uMDM8FeNhOnEJhENOEELuPWKWf3+ygRsTejmtJ41pt/NozZvBN6l8XKPOBooeHj/Ht4PpQ7D/e8uOxgT7K4P6CVw05FU+i/hiQEAu0M0ZkCE++poWbEqy+vWZHom9IR2MpwfnFYCupENSDlfFMSg+rmcuNUauwOfLmcBcnQJPKJsBM3BfaZMb5c0AYoReC2sHB3KovRl/Y/eEBMMvNboih6b2ZzMJa4g71zM3Pupaz2nfpFf4uO34jeLzH1RjVn+cPv7+Kz0+FG4PLYDhL9TlIx0rQWvZdhJ9uASobSofiUInPG2Pt0mosbTeuMC6OjIibuXHLa+K6LQz4XpiP/FhPrFnPnOsx2U0OOJWyXTZnHUqVD3jUC/B12l4qDGjRP/v2ktJ7RHZpl27+yyWWXkrT+jUUxQYFaMgVQ2hmBubu+xARl7f+aExhXxqms6ihr4K1nPknINt6isw45i2ENC8gB39VSZvUBOWIZ6WQRPPYt3UK1wLiSIq8eU9lKWWHLND5rssSx/acIZwchL2nsuDjziKeOya1eeAYOlyD4okAcaG4dxiB5ouJhJP5HhFCgHyJMyaPDPNTq+iJm4z7zCD3Q+jeUe7e82K5bYhJ5UEwjgbYUS9F4NufU8maCM58U
 oWcrykK0
 or4xqE1QU11tBqa8ximAaQ8KNkxkX5AH5cUJAACWTr82k+lKRC1XHZtEQTRt066/X39Lhg6RDp9nwJ6IIjLrym0hVc95nGVoUy39jUiHAKQKp0Kp5KM+UmelrrfuglGWUTmWgwE+B6cwertPjnwwMKJjCI84GiTtgb2sxE18vyuWPs5xG/Od6Sj9zqtSSfb1FOlOiQu3CAVZhWi7ARcyzaJBlxJYsd7MYHgwgrtz6XjTrMDzvljAvZK4GIG5A8pviWubSPS0hdr5k5v2hRhX4tlI892Db2pvHEYcthUCJujx3MD9YlQkkASOippmV/wE3QVl/x/hoelRK58kEdOODQu8Evj8CsHRVQIcWleMkmhyRueIGwVORTJmADqHJ0gqYVruTJFJ8Gq/bAL8nwjyNSjzVR6TER4FDQRZoENUX0X28jEMnQmlkSG1KnvvLGvPLdn2SUbOr4FUpUfJzUx7an+v6doG6h20GkNj0j7UeD1rUwat0MFzFNd4UEv47YCgDyGL2H6yKe1YgSbhJDyfOBs0W7Ua0PJzD8Dyl6CCLSf1J+wd6oabgcATyYg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 8:52 PM, Zhenwen Liang wrote:
> With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio() tests
> MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
> huge_zero_folio, ordered only by a control dependency. A reader can see
> the flag set by another thread of the same mm and still load NULL; the
> fault then falls back to a normal page. Add smp_rmb(), paired with the
> full barrier of mm_flags_test_and_set().

Yes, this is possible. But ...

> 
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
> 
> Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic counter")
> Cc: Lorenzo Stoakes <ljs@kernel.org>
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> ---
> v2: Shorten the changelog (David Hildenbrand). No code change.
> v1: https://lore.kernel.org/r/20261129024728.282267-1-zhenwenliang@google.com/
> 
>   mm/huge_memory.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 75e8641bf9ff..c31fc1c7d01e 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -395,8 +395,11 @@ static void __init huge_zero_shrinker_exit(void)
>   
>   struct folio *mm_get_huge_zero_folio(struct mm_struct *mm)
>   {
> -	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm))
> +	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm)) {
> +		/* Paired with the full barrier of mm_flags_test_and_set(). */
> +		smp_rmb();
>   		return READ_ONCE(huge_zero_folio);
> +	}

Not a fan of adding a separate rmb() barrier. Why not use the acquire 
bit test? Something like:

static inline bool mm_flags_test_acquire(int flag, const struct 
mm_struct *mm)
{
	return test_bit_acquire(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
}

