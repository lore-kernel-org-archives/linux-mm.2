Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AA98606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 07:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j/VyIksa
Received: by kanga.kvack.org (Postfix)
	id 9635A6B05B8; Mon, 14 Dec 2026 02:39:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93B4B6B05B9; Mon, 14 Dec 2026 02:39:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8777A6B05BA; Mon, 14 Dec 2026 02:39:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 64AEE6B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:39:26 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D57B5802A3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:39:25 +0000 (UTC)
X-FDA: 85541788290.25.03B7BA3
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf06.hostedemail.com (Postfix) with ESMTP id A7802180006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:39:23 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="j/VyIksa";
	spf=pass (imf06.hostedemail.com: domain of BATV+46e539ee2d0d9d48474c+8513+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+46e539ee2d0d9d48474c+8513+infradead.org+hch@bombadil.srs.infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797233964;
	b=2pNulLWfBgxC80zpNE4gVWs73Rj1NsDXQx/bc3sVPZz6zB9NW0ujEtMlVTusNJOGWisk9c
	Q+lfRbz7xQk8FSV9/pCp928liPCgXBA3M9E0JYvlyjNUNpO7ywh129YRBjHymE2iaJZUIU
	XgHNeEOM2gfR2P2rChUamleq0w6re5k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797233964;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0XHcLkVX20DyYrN1PY0M7VvynH8ncLHO2ULjwk/WkKc=;
	b=aV46+M/2PCla3q2KX3nMD4VaYK7rEaQXOoTXlHUJmqFnNyf56iF/ugwgsv6cFu/KiIiMwn
	OLAiIs+wUtF1Om+vXO4QzltmN0WdgifuN4q8LDPQQipd32D/7E5tJykCi25bSd8Fi1PV4t
	W0gJ+5wDwW8S42qyNdYDiSvue3PaJOE=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="j/VyIksa";
	spf=pass (imf06.hostedemail.com: domain of BATV+46e539ee2d0d9d48474c+8513+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+46e539ee2d0d9d48474c+8513+infradead.org+hch@bombadil.srs.infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=0XHcLkVX20DyYrN1PY0M7VvynH8ncLHO2ULjwk/WkKc=; b=j/VyIksanSmtELiTeVvssJhb1a
	P2Ye+t5EYjudpiIQe15oTYFzSPq4za3ZKmktvepSkouCd07SynpqSFWciO8tJWjqLohDIs5+o97x2
	smpqe9CtNV3oLUSekOkyiRg7eA5mQswo5j/L8BbBDovRStGB1qeVjbbwsrURlYEvlLuHiBr6qZ4oW
	mPWqhuqBS3FhReTClTpsD24/SkwNRTAdJGq01AKKv8orCVUq4He1mQK/U6vY6josZPw9r+CwTmPbP
	VpVuHiYnP14yt/k0olTJ1CdkSUyV8GLJwCxwinrxgMmGmK0COXP3kKbztGozGPB69jhphNf5ao2de
	wmADRnzQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0eT-00000006Wf9-0Izb;
	Mon, 14 Dec 2026 07:39:17 +0000
Date: Sun, 13 Dec 2026 23:39:17 -0800
From: Christoph Hellwig <hch@infradead.org>
To: clusk@northecho.dev
Cc: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Christoph Hellwig <hch@infradead.org>,
	Michal Hocko <mhocko@suse.com>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
	gfs2@lists.linux.dev, ntfs3@lists.linux.dev, ntfs@lists.linux.dev,
	exfat@lists.linux.dev
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
Message-ID: <ax-dJcuiyVYcDcsm@infradead.org>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A7802180006
X-Stat-Signature: g9orknsm5myezb3ie5mpybgn8gaqji3d
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797233963-998238
X-HE-Meta: U2FsdGVkX1/qoqF0Elwfrll3rhJc/Cyd6tu4WInb8lPY5wA70jHt0d1D9HnFDEYL9sLNSn989RhND6W6BKXe30oDMntmyx5Afzl63dlfZIWTfAzk51Wj4xRVp5Dq8M1Wssq2FuUAvsi+jQlZoIj8cuf+MuqRm9xDl6OzjqPVo7idO9n5FdDk3NoIRXBVGh3HVWqdZjPOx8DOJ+9C6uAoEg708enhinrK1z+FiDWZzKSjDOtkZthecG99p5P8EGkzzpiUT3/+PRXSlIt/f2XqaLtmTnobZq99Uas0q+BH2NmBK61+ZWNuNjWdsVob9C5UrCoqioh4npSID4BaFKy42ldv9qAsB9dyt752MWcfKq9FcQzM+nHjPBRWvDrQoNK5E01NzuXjKszvMBZl+AwOMRyTxfBYCCUQbm2vfOj2KDDMVxJa+aZ/jeCMyysIe1eFRxKQ9Xizd4VuZDn9twylPcn1IxceOolU6Du1VjqKguH9NiiqHtsPFO2DkVJZlPrlT3UHovngfw5F8H+EhsvXbae4lADJfy7xiuqgQG+Kbk7StOciXRM+EE19rWGhMzYLe1/HeLUWVQUZS1yVUYUokYKDxyNXOIVCDkAPhEHXO7kSh0hTkZNwHf8twYblq5bnvgjg+JiIbvuQw2KglgsarkKIO5C5DMBv1AM00YsqBf1EvexRfKQPjdor9UbwCoaMcXgk27v43Sp+yqE09eukX079hxbbP1/FhK4+jx+625cq2MnJmnwzgaxRHM4ncmlPTAE7+kriBxYEpuoxuyIPs2bmj9Q4jJTIL4J+t73JPHz0Mu9Tre2Q//nhfRNitLKw4nuKp/YFcrbRSRanLCggEHZSAwtYi1ytLcjazG44RCMWXdLkVNOtJy+mLfAyNBK202L7zpNTyX0ve31nmgEISicKHv1J6qLMshw+OapnMSnZxqQLJTG398dGe3DWkwmrjkiQ8mwLVsAgv7dcVAD
 utvry9Ll
 U9ubi/m/gXYq1tp2ZgvqmPeB8SO3/a0twEN8DwtJ4Cx+vFH9IZ/InXqLxD35Lby8euujy8AsP6IJUj2OOoNG3ivFFwtuYf++yflboFiRP1mKmQmCZcEVnStoiLJs6YN8jn1hXtqPx206D4fv0CbkEUCKIrfOP//LD2o2mpGnNyebA5uF0f6a5rnZnEQ6IEThCY60EKdG9nlCQagVWKxxwePPjqG5J1OXU8WEu2fBxw3Nx4OUPMhJT3XxwC4fN78J00gneePnMJZcd0ifVFM1nW0zNNHGMlZqx7wWDOnXY7a3hNNWy5Yrs9EL5r4Cp2tnWsZgZLeZpW9K6O2iFcm6Y7OEdwhhP5iOOnnZaj4G8jZi3clTqi9945A2P43hL9hI+di5F/T5268abG11pE9ah0+NTIPex/5Nbr1rF9FxfNJAeOniMrQlEoQO2vJ30ygWqXz30Oon+aE9JOPkQfUUUypE5dH2j5PNT0BnZTxR+B9MsmnqADyAaD/1515QzKgfy4jXrxneWvVBUS1mVvNdcegJAWfm4DluVtHzusYEIajUIRya+rZ0YPDbinetdAF4Y2fx7GBmz3yTjFJ1CRPH3zsyAs6Vm1jMt7Za1M9Xs/7TxR4kno0gW3i6wzIAiG11LZtawwacNRungefH8ck+sgXLqoMnhFliKx/JPL4c0qI3c15YeW8wJk+f343Zb27ZdGKC14UWIMn7e28ICwapOFpIb1r13a6DWk7y33R0fovubK4HrvmdSCz58I6oC5SHmjOnicKNPC4wh4OVemSZ6VudLRw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 08:58:05AM -0500, Christopher Lusk via B4 Relay wrote:
> +	/*
> +	 * Zeroing is often one step of a truncate or hole punch that can't
> +	 * back out, so only stop it if the caller asked for that.
> +	 */
> +	if (fatal_signal_pending(current) &&
> +	    (!(iter->flags & IOMAP_ZERO) || (iter->flags & IOMAP_KILLABLE)))

Let's simplify the check by always passing IOMAP_KILLABLE or write and
unshare so that you can drop the IOMAP_ZERO special casing.


