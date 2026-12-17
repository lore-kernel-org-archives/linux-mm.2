Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E48FC606A332
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pdeJEmP2
Received: by kanga.kvack.org (Postfix)
	id E81806B00EF; Thu, 17 Dec 2026 07:09:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E580C6B05B1; Thu, 17 Dec 2026 07:09:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D6F076B05B8; Thu, 17 Dec 2026 07:09:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B88526B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:09:34 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AA093140239
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:09:33 +0000 (UTC)
X-FDA: 85553355426.30.DD9C842
Received: from mta0.migadu.com (out-208.mta0.migadu.com [91.218.175.208])
	by imf19.hostedemail.com (Postfix) with ESMTP id 55D4D1A001C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:09:31 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pdeJEmP2;
	spf=pass (imf19.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.208 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797509372;
	b=bA3vvg09d3VgQxTHzNqp8BRKx01sBv9r5rp08VwjHfvLAkK4dicIdoCixfKMFqDCeOPuPf
	aEDC1GgcSmfrnKd2z4BtDZWEMHgm+/WkkUGa+mWcUd0InkfRtq+cf7oK+LWstWagyJdqmy
	b1lZdN5EE0yG5Wjus0O7wS32QI3XGPM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797509372;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fPjGbRDXwpCYkJD1GNKtKk4C0gTt1tKmk9t9yWf4n/U=;
	b=1VjJC4mZ64oVoQKQ+Z3/Gm+BNdxpFNoEp4LyunqJHkmLBP67nU93CH/iIwLl9VN+niBp8H
	qsfeMGdMjsDfrtlDIMzmGRhp2v8erYgMrSPMMSkXe7lkQAkZkwvJw3av9480ATCsOeJi2B
	0eeXu6zjBiR7ZHfo7AV3DNBdjnhLuxk=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pdeJEmP2;
	spf=pass (imf19.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.208 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=0vzVfFvx5WHAy52qmS9K6G2f3du/qTPqeE3OKoqUrRw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797509369; v=1; x=1798114169;
 b=pdeJEmP2whmO/O4Awdp6OS+qIUhefWvtmBtirNpGNCOwedyakuKFkPQPAazoBSaMds3TxImG
 n7/D9jzXwDfLmX7T5l2D73yoTVd0b6IrS7W85sMUwvwdNUxZq6+jouTuuUMven1ll5p9Hxdabrm
 Nu8bKkPmNjs+q9D4B7CIksLQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ab7b91929d90ba7d;
	Thu, 17 Dec 2026 12:09:29 +0000
X-Mizu-Trace-ID: ab7b91929d90ba7d
X-Migadu-Flow: FLOW_OUT
Message-ID: <e8656602-d579-46b9-8ba2-aacf2d3aaa44@linux.dev>
Date: Thu, 17 Dec 2026 20:09:18 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/13] cgroup: Add css_task_iter_clear_cur_cset()
To: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>,
 Zhan Xusheng <zhanxusheng1024@gmail.com>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-5-tj@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261215205342.1042564-5-tj@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 55D4D1A001C
X-Rspamd-Server: rspam03
X-Stat-Signature: d8jzegywhgq3tfz4ppogf3ezdttgqe18
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797509371-449386
X-HE-Meta: U2FsdGVkX1+78aMQ0SLYSJpA+V+5HHKrMzXEtmazmBNuiIK4dLZKCDFHkZA+WaEfeVq9TorwAAOr3zxLdQVjhNfC1Ok0gXC7F2IXghxz2UYyfkJsSzcPApgWFjk5HX46cyxtiK/i9vP91dvrY2vswpoRNiFcCfDhLhJvrMPBYaDaLKSDz5dDFofqOiYiseKwRygJzSie5kh3clnZYVyd1TEdjD7rWdV3jjMRs+Y63AVTbtS7+zH8Y8CyLueVcxYu9XbEw8tOb1SXUhG4ClZrMyuNnTfSZw6nGU+DrL3DuonRBULZrV5ZLq8Uq3gjpa3/FGXHXNHToDSjfvHj1U0mapyA18/pgXdPt/tZ9xCKZC/l/6O0ozxIVdOSReYpDig/DFhdrfCvbe4hJuTzCbLzKDKpC/exp9M5muoZGm1V6CpeK1l93onE7/g7pAyoRShnAumh7mkRl8BMazQSWJVcGkXsoNIVATZgo1LBEh9FtJQ4+PvjwVg6XUEc9preO1Gq09W32IxfRE9w4kZGXi1r1X0tH/qNhRbcPS16vsPWDWsUxxyq9FqOe12z8bnK8kusRNXN2Qg6+EiZwmQ4W6qYki1KOwZem7DFFfxAn/58a7gu1WuzuEVUIsx6jQix8vBv0YIWrMrrcgElRPPBNQZCxK7BcXopFE0WkYzso1hW1Ibq4GsLE1BZps9kavmcK9yc7Ds4WEQ+8mymKTNAFSzxZ326HHVLix4eOAN4ic41bqtT6UvD44yd04pB/YJ3+95Y8koNA3vMTB+PXj+BETbpbxuuWkC2XRxB/rBTNZRiq7ANQ8rbO2t3d+gRwX8C4sAiGbif2m0uWqhmE6HjFhzeUBcSXkb73+jZ8s0LjhQV4PUoFa9tXILM34ckx8JMp4KT1NK9GdUtHyiJIbuk4JNQkGF88+iZ0J6mSn8zjr4RHCL6mTEqeuVZIjbkkdR/KUD6sfiSia/d3faLCd0etz4
 JYuSZJHA
 T+CeiadVEUo7SiIdN1ix5+7SxWrj9cDsTTFRB72HY/GggqdpLkX8Y+JaZFFhGYyhEsxgEpIE8ABDvldFtv83zuPFPKcfOfmXx8FOYFbuHfdlieZ4YjjtlfHkV1dr4Xy8ICGGzdVBFL6YlK8LeFdOV/3xhvGu4LbgSKukzjQTDXy9zTkjv3aemP4t9SkfJKx2Lt+hkwqOKacy/yRgisEW59fs/ut3CRwq55WfSmRmFEa9HAxb9pb/GIJOIgZIm7wp3+py4njku8Ru3P9AD/GM4Sou/GMuGUYayh3WYQL7W0OTJD0IXfm8D1G0iAqTOMwuVRwfc96acIt7Ncz9QvGPEQCrdV/MYbziLGMZdrJnUexqiR7AivlkgxLvah+oyEv1jHRVDgBl/e0CDNsbpHk1W62EMNvsn6xjM6YR7ncIvj0y7rmqTj12Hc4A4Zm2X5TaZh7Si9Oxkpx3QsOz9xalq8sLJgfGR5Zu+6XoKTWhHnSoGK8iIYwfhi7jkcN6dJuEwSX8piZtGYZB9GDo+bqSXZkKA+3qCjcRkXMus3lRGci4P+0jak9fAtdC0kZibsITpdI7e7B9Gbjg7F8w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 4:53 AM, Tejun Heo wrote:
> css_task_iter pins the css_set it is walking and links itself on the
> css_set's ->task_iters so that a leaving task can be skipped. This is undone
> in three places: where the iterator moves on to the next css_set, at the end
> of the walk and in css_task_iter_end().
> 
> Gather them into css_task_iter_clear_cur_cset(), which also clears
> ->task_pos as it points into the css_set. This will make it easier to
> separate the walking of css_sets from css_task_iter. No functional change.
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> ---
>   kernel/cgroup/cgroup.c | 33 +++++++++++++++++++++------------
>   1 file changed, 21 insertions(+), 12 deletions(-)
> 
> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index 7d2f08887118..5268f430bf37 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -5326,6 +5326,24 @@ bool css_has_online_children(struct cgroup_subsys_state *css)
>   	return ret;
>   }
>   
> +/**
> + * css_task_iter_clear_cur_cset - Drop the css_set a task iterator is walking
> + * @it: the iterator of interest
> + *
> + * Unregister @it from the css_set it is walking, if any, and unpin the css_set.
> + */
> +static void css_task_iter_clear_cur_cset(struct css_task_iter *it)
> +{
> +	lockdep_assert_held(&css_set_lock);
> +
> +	if (it->cur_cset) {
> +		list_del(&it->iters_node);
> +		put_css_set_locked(it->cur_cset);
> +		it->cur_cset = NULL;
> +	}
> +	it->task_pos = NULL;
> +}
> +
>   static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
>   {
>   	struct list_head *l;
> @@ -5392,18 +5410,13 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
>   
>   	cset = css_task_iter_next_css_set(it);
>   	if (!cset) {
> -		it->task_pos = NULL;
>   		/*
>   		 * The walk is over. Drop the css_sets now as the iterator may
>   		 * stay around for long, e.g. in an open cgroup.procs file
>   		 * which was read to the end, and would keep them from being
>   		 * freed.
>   		 */
> -		if (it->cur_cset) {
> -			list_del(&it->iters_node);
> -			put_css_set_locked(it->cur_cset);
> -			it->cur_cset = NULL;
> -		}
> +		css_task_iter_clear_cur_cset(it);
>   		if (it->cur_dcset) {
>   			put_css_set_locked(it->cur_dcset);
>   			it->cur_dcset = NULL;
> @@ -5426,10 +5439,7 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
>   	 * walked and making css_set_move_task() advance iterators whose
>   	 * next task is leaving.
>   	 */
> -	if (it->cur_cset) {
> -		list_del(&it->iters_node);
> -		put_css_set_locked(it->cur_cset);
> -	}
> +	css_task_iter_clear_cur_cset(it);
>   	get_css_set(cset);
>   	it->cur_cset = cset;
>   	list_add(&it->iters_node, &cset->task_iters);
> @@ -5600,8 +5610,7 @@ void css_task_iter_end(struct css_task_iter *it)
>   
>   	if (it->cur_cset) {
>   		spin_lock_irqsave(&css_set_lock, irqflags);
> -		list_del(&it->iters_node);
> -		put_css_set_locked(it->cur_cset);
> +		css_task_iter_clear_cur_cset(it);
>   		spin_unlock_irqrestore(&css_set_lock, irqflags);
>   	}
>   

LGTM.

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Thanks.

-- 
Best regards
Ridong


