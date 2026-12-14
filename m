Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99DBF606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kpY5ukna
Received: by kanga.kvack.org (Postfix)
	id A5EE66B05B3; Mon, 14 Dec 2026 10:54:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0FA56B05B8; Mon, 14 Dec 2026 10:54:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 925B76B05B9; Mon, 14 Dec 2026 10:54:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 716296B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:54:49 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0D02FA03F3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:54:49 +0000 (UTC)
X-FDA: 85543036698.19.6E07C12
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf22.hostedemail.com (Postfix) with ESMTP id E8041C0008
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:54:46 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=kpY5ukna;
	spf=pass (imf22.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797263687;
	b=DdP6fL5Uc2smQfYECfHIBdlQmWnCfdgkWZJpClW3nSZt3k+Evh84mUaYtE5QerdCU2VdGb
	s/LWV/HSOUESI0SThtsHwfhIhDBIHpZTvTfQTv7EwgQ+weniaWozuYyDCDIK1/zUiAJzAQ
	TpG5XbvHj1k6GPfdZ2ZjXgDcmgm4CK0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797263687;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S5xihTHD7ZpRbFJVXHDMZDvUTG2sSlOXcFZK1QPMzhA=;
	b=7rU/zenLdO77Pu0wtUppWdrr6vVWXZ5IhBSYRcSU+vgjqHC2oFQSdef421YMILP+qVyveY
	SVm96k23je4+1UXKLQPeYKAlh2Zpa/gH8MaVaRyCakcmbo6Etoizk3mUmpkWkIWcvl+Ihx
	JkZ0uBzIvAjsj0SwhMOi/xdipUYat48=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=kpY5ukna;
	spf=pass (imf22.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=S5xihTHD7ZpRbFJVXHDMZDvUTG2sSlOXcFZK1QPMzhA=; b=kpY5uknaPYz9gCD8m8EpUA6Arm
	6NmWw7i491gis6XHDHWi981cqnw/SUxFNuY1RNzDrNZycoazQa+0UYRftRYnvpHOob19D04r32tAb
	pm1/Zm+zzPuraRLwTryDWFSIbpUpZA9URXDh6DTU26y6ptN6wWxNR+5vpRtSftBnh1tJkoGUOZ4CK
	pFIeKKzwQEwO9zitfHgSyyUQFn5T4SUNsGvFxS/Pjp1CtUH4p1Z5/qGEBWL+FNFDOmJ4dUIbAMSte
	8diDFwKvRAQ2a7xrIKH24lw4ox8K5I8GzvlLKpOnqXxjhurcmsDSWOwI/zCKuYJ8mlbZ2dIkD40Fu
	bvJ6LKTg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Nx-000000087Lw-1yBx;
	Mon, 14 Dec 2026 15:54:45 +0000
Date: Mon, 14 Dec 2026 10:54:44 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	maple-tree@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: maple_tree: mas_prev_setup()/mas_find_rev_setup() can return a
 node pointer as the entry
Message-ID: <2x4h5bpxidvfn7nxnq76vi53xejliwx2mpqksao32i3b4wgylb@qwibrr4vu5bh>
References: <20261212150825.178168-1-malhyuk97@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212150825.178168-1-malhyuk97@gmail.com>
X-Stat-Signature: g4rmznx9g63k1f3gupyhegeoch6hibam
X-Rspam-User:
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E8041C0008
X-Rspamd-Server: rspam01
X-HE-Tag: 1797263686-992436
X-HE-Meta: U2FsdGVkX1/nmYLH54NglNFfB9thODZKKOV41+qVC/sWAWNDqMJiaa6dTEdArd527SZhed9S4XE2d5KFFYUMQvy8Knm+X2uOHR8xjNel5a3QfRTAMbCFqvdu9bXxdHlQoF1JTHgDHI7IIfnK51Vx+dg+htwellKqiQ21/g8exjfY+Ff9I/aeF6nQzy/hrj+ldF9rpx5z0YL4arO8WteguCsFQMmcOkPQndqj93zXbvZpefKyTJ6MynEyB9Q2mAl5VWHxHszrqDAtequdtqm8zA23j0z3w9fVHc51YTHfd8ttzMoQQ3WqxXyv4i+/IN//cy0kv7lD7gMoxcVbveriA72CmZVSKqan7Z2wJq86pkMdTT6TnGZNEeznXjxWJ4ivn9kp3hPf/ANy8e0spw6MHSodnVWWX1K3qkupgZ2pVdMsdZaKaPVdO1h/f0wq4XGUFLtO6EZ9D+X+Pfh79JQWfGJnTf24V3wGMKmn2OzOWpn1Fn8P28vLTQGjvjJXDhcxWYD2oxiJ7atCgJmenPIzZVFmhTKThLk+qJ3e0i6FjSONNztzhHe/RmeRWqkZMeMC2zMYpZaNpH8bY5dlea0Ugopk9bcWuD4jEC+Xq6LZkEDxD3nJZV8t8i3Q8+fAE4WwlW2PgYMiNzb7cgszTveFrKV/GJ90feMKkvT1c605YbB+RTufZ/c1dvyNPjxA+9wQqBD6Xg1/etILo+J8qbfEkDtveaCf8sxkIxvczRv5ulh2sJhvMFfq0+TbzymV8RWvTlk84kVRvjlQ1J+Offl13R2hI7fokWhPX4o/vbogBopRLlJ2wzS1TwJigdCcrbtCFMOdgLuoSzltBjm/TfJFns3TpxRacpq1jQkFh96TQoN2HykzCPlvYZT6g6BKNkM5dSA0HOPshJ47I49w4DlCdNMLwDisCyGCaMoaNck9MC31VKutkCLk+slv7K7CJO0kVcLPvx4h3NS2etIf9Uj
 ZG/9YQo0
 dUFt2L/JQ3Zvu4IlEfNH6fUdN8vGarrtTCCxIaMmxUnOoxct7oRjDWdwkkU2Z68Qv36X3M8xKC9KKZ2AjQtJw5RYrsj5tZXwMS72MEw1cTNK4BGhpjaM08ODlaCtsQQ+6uoVf2+Z6490C8Or6pJZd1I1tZ/Q5GCDV22PYZEf3qY5s4ur/KN4AX37+UI+wpMEOfjW20dZVfVHaJwh3nB2cxs6QFWytXIfhcx1wOvDz1AVBcopvXyCAcAQ5Xg2hLafWK5j3nGs6b0VCzlnxyr3mpWvniHlkpl+Vf1zLw21p+W6FF2m8dLK96HnliHcinXrps+YoSR1IQ8UxwQ35CRznZ5LkdQUKPRb52k2WgL8t4a4hiMFFUjbI+I84pphEfryUueuddjBbDe6e/SwxEYwjXfKNEtq/kx2Su4Z8UTjfswK3vqqw9Mxpc8zMwhbKqVziIgH4ghhfSp1ai5LtRhiKHJQlXllNNwxyHa15
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/13 12:08AM, JongHyuk Kim(MalHyuk) wrote:
> Hi Liam,

Hello.

Please update your mailing address for me as I am no longer at Oracle.

> 
> While looking at the reverse-iterator side of e8a71f284ba7 ("maple_tree:
> fix rcu reader NULL dereference after the tree is emptied"), I think the
> setup functions have a related issue that the series did not touch.
> 
> In mas_prev_setup() and mas_find_rev_setup() the walk is done once and
> then the root is read a second time to produce the entry:
...

Yes, I am aware and have a fix that I've tested as part of a larger
series.  I will add you as the reporter and will Cc you on the patch.

Thanks,
Liam

