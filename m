Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF3E8606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 13:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5ZSZcIx
Received: by kanga.kvack.org (Postfix)
	id 16F6E6B05B9; Mon, 14 Dec 2026 08:46:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 120056B05BA; Mon, 14 Dec 2026 08:46:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 05CE86B05BB; Mon, 14 Dec 2026 08:46:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DF9116B05B9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:46:07 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 511EAA03A5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:46:07 +0000 (UTC)
X-FDA: 85542712374.02.66F5862
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id A62604000D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:46:05 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W5ZSZcIx;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797255965;
	b=a7K0sGH4ondmthd0zI3rhBzfZaJqSL+rVgzb84j4aUxSCVqp/j/DNzwoYcAZaf5PTnmi9o
	6Bo2Cpq13ZDQJVXp/UNe7SzsZeD53GufZLOh1/kqMQkiNDhZWZSuiu16MBuZkPELVW1BRm
	bCGlt2AN2YnCtAvVlJhQIykp+4Wwu+8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797255965;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2c6EjjSMNFxr8xi2XJySgPP7cZ8LY4gXQ/Efp2h29LM=;
	b=JfKd9+4QPJexqWqX4bCTc82P1h9vjvLdQTgRLAITRcidgXtZ7zPjf99mXHaB0dlcqvzgBL
	QwdQKCj/fvdznFkQKkfs8v/tUDTW3t52aGmJKomN7L3sYIbCIAeU1oWwdGoCTbuwWR2KG3
	6MsqcPcUXYWQLsX6H1/YsMdAgLQ+EuM=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W5ZSZcIx;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D36234093A;
	Mon, 14 Dec 2026 13:46:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24ED91F00936;
	Mon, 14 Dec 2026 13:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255964;
	bh=2c6EjjSMNFxr8xi2XJySgPP7cZ8LY4gXQ/Efp2h29LM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W5ZSZcIxNVk4wUZJGRsgPGVhtufxgGU3RagFzCTEziG+JCWDs5eyGSsYWC0yu1Qy9
	 faGx88FVL4LhXyooqMSabBfS7KfIbnS5l46DilvVfnHfQBnexlYoaX97wsPwoibSmb
	 AMlpSxqZviXae7A5hEfSVeF3/VdjTkF/1BOIX6l8xNJxYQHVNlXM64MDzObbUexxzk
	 C8o3Sf7O30yWAIMtGnfICfgsGmBkaIeYmuhkTY/dxyjLDpO7DjvlbtyXRKFOZREYdm
	 AMh76b7mcwmjBlNAIXeX62KRch6ODX6gH/H0QwAna3xu2WfBGu8nFVmMQSX8P5lYNk
	 vlOpEVMBXA3uQ==
Date: Mon, 14 Dec 2026 13:45:59 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Michal Hocko <mhocko@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, David Rientjes <rientjes@google.com>, 
	Ben Gardon <bgardon@google.com>, Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org, 
	LKML <linux-kernel@vger.kernel.org>, "Paul E . McKenney" <paulmck@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v4] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <ax_zA4uLBLo-SZLO@gremlin>
References: <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
 <20261214134257.37706-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214134257.37706-1-mhocko@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A62604000D
X-Rspam-User:
X-Stat-Signature: rx16utb3suzpp55ry3oide3rgzb9riuk
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797255965-211226
X-HE-Meta: U2FsdGVkX1+V/cZfjJMt84ylGT78PWw9YhvmzT5iwFGvY2UnO718DQIoiaHiNxFfgnFWhgougyu45MFUWVK8uetHsI+e23UVyPTEshzHVKmFo6d95CTl52PfSHBbtAmczTt6Z/EWz2g5ffOURKpMRWQFj2wLvSBf4gDzWqNy4s5dcfSWgBKiJJYD0NMHO6nefBWDYCYAjHXxnqiEimjqGOcxSpnQOj6px+p9/Q205vLSOxTmL+YFUQHuVsS8plAaIpzv/DcD0MQpEgiIkGbqD5R5yItzsMY7SXpwi5pxj7RZ82CiJF0/7tjyFVllNUwdsCxhOOdboNdK3TAeQ+YaaCt2gFAS8IbDCKnUFfXt+Z995+jnxGGghnZ0BTTO6vFNV+7sg/SxLcHZLdVWXBk5VKGHcvTYDNWSz+T8j8YDYeGxQhqUl7Em+9bLcvEwjxbrSWprqtDDTVBEnNFqboIt05DcCHOuwEPthPFvoLp7+vrE0c2vuKY2pbWuTQL8t2TleP0hRsS11y3KfHTmsMQMgMPrdciWSF/RP7t/ok05+d/iGhtzua0U6XPnzVqSpWnmApvckDjffObMPxthDs5ubE3//t9IErjupQoyrdnXufPGh8YuWe1d2YKQPbra/zZG4nAL735Ns8DbGWpI/DZgdvZ9Gz9yfIYXkhk+bvIEk5z/xvZS0kMNwxcV2cpG3W7UpncMHzQy+zO2NosAi7er8VLA9bVPUAT/50jv+nE2KPshNtKDxF05uUHZZowFFEvadxhC8OQDDZXtXRE854gUqDm71YUsw3MUbtqxqDiCZE+GAT+8Ad6SksB3uBFvYsbhy8Y6mDU5WisIDOwl8Se5SM6OKaVUiqT+yidWLVaThBFo7QO3OExQWC6rjc2JcknwKz4uUSudo39Qt9Mlgot6MAIGbB+icuuuZFjKYR/dwzFrblmdbbI64pluBFCqSNJiZQ4VzmEuL6pnh+Fc0VP
 NzAxkKAj
 rOrT4J+t3LDV7lxPQrKC6KWs2jNRu8JT4IqDnTtmneR+g4OpH5QdYox9sMnMIpIH/xIR30mx+wDMM5Q/QoGZI2aZ0yqYfm36GBNndH8BfWXngpiXvPZEW2tKqIyE957KLn3cNKqMW5Ze0md9d/pSkqe+2HOuUmIJxKrTNkcTHoshznHYFFwv2bLLkLjY/H3gOHSY9n5RnELTDxj0a6bmDxFVF3nWSamFxGUg9TisO1GtGSN+OlSFWBXK5JAkUnP19L1S0lPEjzdklcsQ56cue8IiSIoPXQl+u4sf3zs0cfpnY6iwu0cakVKNFYMYeUJvYfDk0QvOR4XRCn355sWSC3ffsamLpYA3dbG+iaWXBEdX+/tBGDn+2s3lGRgisaubzm11xjjJPpqO3QS9eAUqQMBTOO5XqyBKJ6qsstos7ojmVyKh0XOtVWSpKrRTJPouTR9vDpzbB+2PsLf0UXlnk+TcCHyxJGLf8tm42XKgfyyYHRUK4ApvgAPSjrihZh7+ebJfKo786GW10R2NPsHntTdFAzw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:42:57PM +0100, Michal Hocko wrote:
> Lorenzo, I have preserved your r-b because the last change is trivial
> and my crystal ball tells me you would agree. But please let me know
> if you feel otherwise.

Yes that's all good thanks :)

--
Cheers, Lorenzo

