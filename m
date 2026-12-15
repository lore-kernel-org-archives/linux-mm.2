Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DC9A606A322
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b1di8X6T
Received: by kanga.kvack.org (Postfix)
	id 6E5D16B05C6; Tue, 15 Dec 2026 03:48:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 696EE6B05C7; Tue, 15 Dec 2026 03:48:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5ACEF6B05C8; Tue, 15 Dec 2026 03:48:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3A0586B05C6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:48:16 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B7CABA8F02
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:48:15 +0000 (UTC)
X-FDA: 85545590550.22.D372775
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf09.hostedemail.com (Postfix) with ESMTP id 87994140006
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:48:13 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=b1di8X6T;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf09.hostedemail.com: domain of BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324494;
	b=EOR8y7j9auRTQ6hbCqa71uygsE0o4Rbj1w+V1e1WpM3ec8BIiL4ejAzDygGfJEtrXaI9TX
	ZE9AvJ+8cAl0p+Lnsu7+I+xI38tkqhrlldZkqdVhVzv1q/QLifMRr6zcuAASh7bcaEmL7S
	kQa/7k6rz7SIrDx6Zqwy22pVAuHj5wg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324494;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=PaGPl0h6K2FqU+2idhpBIvtuOtjZvQ+DVM7rhKV38NKiqfIbM3m0lb/D69zytf6626G+bH
	dnZIX8P2OzWyDUYlCuKlre/LBuunxk54AaqC+I8204c+fX28Jg7mB7DiaVr/o0JNJN6rP8
	sG2VLXGgtJSSifI21MPCPNR/wFHgL3o=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=b1di8X6T;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf09.hostedemail.com: domain of BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+a248059836957cd83960+8514+infradead.org+hch@bombadil.srs.infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=b1di8X6TqYWvflQmjKkORCaAUz
	HSB4XBeQ2gXSEsXcswBF5B3DmCf/hkPS0MGjdq+f3hNaen61Pf19RmxweJcADpGr0GP8AjiHPxnAg
	k3xx3aSikZgTWJPGYH6nRubK/hdeH/C+F/Oqh/s5pnG1FK2bJpE6RIk54tmncw12iZxFWhfMZhmt9
	c0/42EDK17vE0i1BVbY4MdC5FIALeuxw7VoewCsQNXqIPsoSRu20aFYqa1Y5ya4x+eJa9tmEmtId+
	HpSdfsljBVgDAglKnIKwI5vGDrqwapnR4WaDBN/JfLmMIrw5be5ET7GE5aY0s0a9lKt3AxizWfGMa
	yXWoll4g==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOCd-00000009wfM-2oFR;
	Tue, 15 Dec 2026 08:48:07 +0000
Date: Tue, 15 Dec 2026 00:48:07 -0800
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
Subject: Re: [PATCH RFC v5 2/4] iomap: add IOMAP_KILLABLE
Message-ID: <ayD-xyFY5GwSjH4C@infradead.org>
References: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
 <20261214-b4-ext4-eintr-v5-2-8472d845919d@northecho.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-b4-ext4-eintr-v5-2-8472d845919d@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 4jhunzcozuee6qb5ybbo18doys6coqor
X-Rspamd-Queue-Id: 87994140006
X-HE-Tag: 1797324493-860465
X-HE-Meta: U2FsdGVkX1+Ry7LO3MtrR0jOvQ6QcBwGvKrrtYzsnJCpgfs6KL72TQVnQTauUJMIIeHpKr9jiLZbFG0Eo2b0jzn0YTxQ2g8/KNKXq6RnKi6GL+Al3Fs5tt3ba84WtEh/DD739VBxyxfLpgeItnxJfcUFQsblLuUqYGORF/A5cAs1R3BMV68mwtDew2lDviOiVeXu4T9cqRqV/2YRES1PHcNeAX+EM25NE5W3atcHxk14bKaxT1UpNmTtukSIJvLO7crsRGmbrArYcLAUfE+Z9l0miY9qmSGru5yN2RFCEECZwfW9BKaxo4MDxZprs4+HcnROYYlTRBvMDtJSuOwV0DTrjILUpnCcLLeh1cpdYQQzDyaSOsxsk3GIQLiFw4Ap7Thgzh7i7dN58DSI8Kxe0Y91UJR21vDeUVpqxOwPVXO8HHsN65y0fru2tE3wXa2TqeErhSOpWL1keFTEfM/4qncDg363seiIcwP/b6k/O9tv+qvcUX6RCYgWsGu7UP4iQHw6NNm/tPsKaVYb9jgXealLnZAI/Cy8q8KAc6SFZ+/chijMyJh9Yt0OkfdLYIA5/N9/nlpv0el08UdgTj2SpsjT5R6O0Zav5syp4YmWy6zXtYayoQwcwEQDVWcgVTQQFDv+/G3q1cvJMJrZEt2w+5CG2z/MGID4totdC+ZUpL5zDrZdrAuiA+kbNMAM6Tk+4CFZFfrOe3CEvrcrUpWhwrNIdNj7IVcwRPJPmUvEp9MuiGKpgedNMTYgqd+2TxwDS/l7MPWrwiGXCUyYx+/V3MsHr8yntcn8QNqhDkhoAz38GYQXCvTV8lQi0dRpgXbJk3Yd0I0g7HfLaxPm/QGn5aw9yz9zMTR36l3qVEfjvB14+Gxu7bdIbxWk4R1roktPwpuQpmtrC/cuYu2W+mOw8p+rrlZbuKrOrxkliBgc17cFAKyg3M1GXPx6uWy4zZtZOVpfOXvVuzOq6sYEM7d
 miJ5z0x+
 v/9epQwJ7qqb5mmtZBczHaCiZTO9hvwxQaDxzzz1yVi1ssglFdbEMqwc+tCadOAtx6xyJaRx4tVHO6iBZN7T92d2YDf3brQAkOb/lwwqBMJJF9wjuwiR1iGywUrF1XRTg4D8m+gevGapauzboIM1OByNjMenCoU3mWFf+LMGrNz7cO/iOZFLrXJDw6WV7k0oZvSw/tJNhRkoAO8tqR/o+6yRk71FE1Bj1hkC/KfCdSMmG+0Ewd+MGErzsuVdM6vVbfdr17nHUj49wwAhjJo1XdewLfJQKJ8S8CsrRiPPEnFjXkbRrHC6q+cMMvZeUe+20sB3yjN+R39gGJtDIUYgrGJvQSGp8e7rVphE09mElEzKKrUSvTWcr3/oR4v6kfydn171YEKtyf2Hf7Swq5K+8yLxJN2lNFZNzSsFP3BiMhpjH368obyYjVtK22K55x4yI65yiqUkm1Lw/0rEswFFgd6PAD7qN8yzQFHj4obP0O+gq6ZIeUUg1kMWOZqdCMuV8aTIPe5SYnRTZkxzOU9nmTtfBq6NtMwLRS1+CRka3NxbsSJrgfMtQfAaSAxk7tpz3d5qymyq+Hzle0IzflK6NGLu0TITse9nr2nSSHoh79sJ4wCP0XcRKQUcQtx6L0RJVQuHpmuxM5C9nS8PSemzSe4uCFg/g3a8LMWkYAzsD/rqp1nnq+8h+V7SGeR/pICjwLEsoqVxz4PN4ZoMWmgIn1JFMGSjCYS4BV/zpBzjP0hiqsU9hhDzEoJ74pJraQHG81nhHFzkb1OJIaBDEUbIVI9u9+UcGxq9k2AgUTmqQcgfF+YQ17rd26yKB7Sy9gB4GMOtCQ729SUW5FS7daszeDXTOuX9Yg1HXnsPfxOdtr/jlAB1wJgtDbHw1DHxT66vtxrkcfUO/TRlscCE43osaMXvLnLjdwBNSQznqAbWdzzmiFze2SCsaHpOraeRy+JNvPfYbRBBbs/HFjwIbqChRoC/5txRM
 J06hGmXx
 T/Ujr768fce1sU4/R4/NTmdNLioWJ+72c0S1hTVuKZXbugh66MnZiqPsBD7HtpPTQ9mu2ndc9Fbn2TISyHoHcr+grPZcQo6aF7uCbglki3o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


