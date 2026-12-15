Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 419C8606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vk6Ikykv
Received: by kanga.kvack.org (Postfix)
	id 2C6316B05C4; Tue, 15 Dec 2026 03:47:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 277986B05C5; Tue, 15 Dec 2026 03:47:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18DA26B05C6; Tue, 15 Dec 2026 03:47:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E75176B05C4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:47:47 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7D9781A0E19
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:47:47 +0000 (UTC)
X-FDA: 85545589374.17.8036E2E
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf08.hostedemail.com (Postfix) with ESMTP id 4AAE016000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:47:45 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=vk6Ikykv;
	spf=pass (imf08.hostedemail.com: domain of BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324466;
	b=AJqDBiJRKLLPYJE+GnoX86M81ui7uIkH5bsDl1hHd32LZ6cGlSv6EKFH1DpZbaE2W3lncU
	bEIro0MKDhW/pUwEepbkzKZ8hvHxmmkjFAR+58qJ4TwRMgHKMj328DzNKbVvljEQ/8TN/7
	fPBTU+/LE/OP3h/iHnYtOavNSnE9v3Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324466;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=s0JHaF/Ec9dLSQ4cQ+xJkkNVjDxOHAHG0eitfD9evihgte8KanWUdSTbycdraCsPLzhike
	iPS7043d79fUfMmr66t33M5xJyLbtm8yuDRXQurrT5U+8qFVraYgIk7AygLDN1xT4w0eSq
	bKS/JYJXgZnd/2ya+IwJUeKbmcYZupM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=vk6Ikykv;
	spf=pass (imf08.hostedemail.com: domain of BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=vk6Ikykv1uCk3BhXuYoNrngCFR
	OOlfNsC3iBbAbnxy7aqjzeopKH25Et2siOpMyUTzyhD54ykm/a40aGPI1F8S377a6H/QtoCqv02Mm
	lyCpgu5obSz4tnU0HlPTVoFWTnleYFe6pFH20HmfsgRoQsPgB2nWQKVyGXu1FZ7oE3s2l1RPJid/U
	zNSG7kf8G50IUB9qXKrhLBUKwoe1RTaokJTAIR6gdI+hIXCEhYTvwfxa6WUAI0109OriwkxQVdz7P
	NJAxx11fH0KkBeZEc/zJt4nNecZfP4rsmH2wKsp6yDYJu+Qetxvyo4Kyatxai+Q21NByBvOZFHk5s
	tnKVrScA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOC9-00000009wbF-0cBt;
	Tue, 15 Dec 2026 08:47:37 +0000
Date: Tue, 15 Dec 2026 00:47:37 -0800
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
	Jonathan Corbet <corbet@lwn.net>, linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org, linux-doc@vger.kernel.org, gfs2@lists.linux.dev,
	ntfs3@lists.linux.dev, ntfs@lists.linux.dev, exfat@lists.linux.dev
Subject: Re: [PATCH RFC v5 1/4] iomap: add a flags argument to
 iomap_zero_range()
Message-ID: <ayD-qbt_E3SO9ejv@infradead.org>
References: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
 <20261214-b4-ext4-eintr-v5-1-8472d845919d@northecho.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-b4-ext4-eintr-v5-1-8472d845919d@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Rspam-User:
X-Rspamd-Queue-Id: 4AAE016000E
X-Rspamd-Server: rspam03
X-Stat-Signature: zgt8ha385rfhagcfzhhotonqrub1wgnu
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797324465-184327
X-HE-Meta: U2FsdGVkX1+H8oNMd1U6LH0xMQKQxdV1qOXkgH+yDLx+f841M9a37GTCRzF13bbx97jS048GzY0GVBRJVo6Czb9Or5zlGwYcszp/0p5Kd4KwSP1RrTddl5s5lPQQ+nuWJ3sWMNzsn6qL3Wy5pCJTLQ2D5l6hiGls17CkXYrCZlL+VGp2Nl+EjB1aK8+cwRZrzRsGk7hpHL6MBS0O5FPEOFfNDwhKZ299sV0xoWfjvFrmTIHtC2JHPzFJiDhrvGGSepPhZCGE7fobKJIpr4Wp8tZglfVdBSOr3mSmysHARY0s4UOXvVHrniC1nMAn0/z7sewRWKLb7Tl8S1+R4F7tXxnk6/kwktSCdzAPvsd+jb6Tr4ZHz5reg3twQw3OlrenxMlWZFSOa6vlmJYhnsh6JrGGLkCYMpWeQYjW0YTJ8DwwYqA9syxWzxeHhJGt8N7ZdFz2Xhkp2qq+G3n+Lw6BB/hE5AVAhCP7RY8ww65TOWOaztQQ6GsZYNzqsrOBqlFZKH75WAJ9NFDYrkJa7Uj2NiSwh0NG7N0aouSvmthQXjUuWEauoB7FNTbR0eAmGODahGkY6N6H9jvMmE7dW87gAlUrP/0fJTC2Qeo4mSxTHYWhZ7CUObmBYRiECfV4HwNt07ohMZi10ig7DwaJWK/7xri/DecEznwhdL4JVEObdmZ676MImgsG4QHqBhNk4Za9a3mA3P5InhOsIm5cHl1BimSLZJ/Xx18uXlr+wheqvVyln8Q/WZ0YLIHrlakwktIFDTMzj/px8hFeiODKtQ8AAqMMgsMyHXnfUvzktJe0NcVUApxrtsW3sXa7UjPD8ehTJRk0R1igf6TpzB42h3AegL888+ZtUcPMHZgrXEVrhcXRoYYRV3L5cIEFMcQshMjbGGVTFfG3Hxv45og8vxRLuyxqwSmKOKHgviODxtbfTVh1yqMWBwqz6nXLVBPicpxO2SN6afvXh5fIT4TERpK
 Y7r6OAVp
 DCLHCZVdzDNViaM3GGp7EzI6V2BQ5fuO3ekPJZbfDWcCoFSjEb4ao5Bckc4IYIf5VcUCnJgrl4JwOlMNydgd/oKudS4LQDqDhRh+Jpx0rlB6DFie4o8XVe6CEAWStxzrCqI9og6XGJBgc/HooIFLpdZKTIqTn3IveBJIuLn1yXaTVafu6aRwxWoYOWVn8yYxOwfG5+jQv2k7FT5qXW+c/5hQsHcLAXvqglFO7nZMLZcbidk+9SLSQJCzpWw3VIwZkdWxJ4c5J+S5fSZYBOcaIj4DCHoWih8ojFu7vyLVmgp/1SBRINZLChILAWaIAaxVPmh/zpycsv0u9HjDqwiSokMUY7msq5zSk/mqOpJKYYe8fupL30y2CfvX/NaTnNLxfo2WZZ2zB/CoR63O/vYkYK3ufgz9HzQ/drp3Z9cJn46M8pEQdmOJzf0H3cTPDYcm2TQvEO3OLn4jXK1ncpi8kPnbcAXiKywhZVyLPsX0HiLUzxqOkAPjv+8Gg5jAMKDR4g9g63SsFQIuX/l4xEaJ4UA7m8Ckvl37H7aexFjD0cjTea5K9U4NDAWnRPcOO6+bRB9S31G80rzvPOugOtnKVaYDZAIbc8ooQuEwl4TUl7czdwfoC9MJNhw/fTXA4oAUuD6ByE17xuKQ9VKjfbKLf82xznkg8vvTnHbMnD3yDNTXI05c66pGe3V331IhE2rmUv5xenKsYUttZlUwFWXhe+5D9tubsvwt9Lc7jM7GZr6kHzbFlkdBnguxZoG4yff9DcwYAbPhx1goNvJk7g9NvWKYa1xKZg9+OSdkWNnjzek8KFj1pfeRQwAfGdiROUlN235FPMoETMaDuwHAyLPIZeb5q5vP+ulo917kyO2W5P6ifuvwU0LPmplH+0HR2/y5l4IXxMxXLlzqy5V5tE1Fc+PJMQYkzUwDlNDfqtwE08dvF/QMOJ9I2SOAa+RBdFsgobWdWjGsqytG/Y9RjVcuv7nc/GQ4j
 fKHvsWqs
 Y28/TAcrNXl3RvCM/NY5ocwgBESBAUrzmH9bCZ5IwzHIynQfU4WT5MbxMfmJFRNflbC5AtKxT5wNS4TUSDwFOh8qOG1UMnuM/G37XetviAw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


