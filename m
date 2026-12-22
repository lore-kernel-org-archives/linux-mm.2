Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CDEF606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 06:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=B997URri
Received: by kanga.kvack.org (Postfix)
	id 19D186B05BB; Tue, 22 Dec 2026 01:53:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14D9C6B05BC; Tue, 22 Dec 2026 01:53:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 08DB36B05BD; Tue, 22 Dec 2026 01:53:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DC87B6B05BB
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:53:14 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 61D1E1A065B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:53:14 +0000 (UTC)
X-FDA: 85570702308.25.079A8F1
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by imf02.hostedemail.com (Postfix) with ESMTP id CDF4F8000C
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:53:08 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=whu.edu.cn header.s=dkim header.b=B997URri;
	dmarc=pass (policy=none) header.from=whu.edu.cn;
	spf=pass (imf02.hostedemail.com: domain of 2024302183046@whu.edu.cn designates 162.243.164.118 as permitted sender) smtp.mailfrom=2024302183046@whu.edu.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797922392;
	b=8ZiSgc0zbyXO+PFPCVtDQThs1KXO8zF0MRcLd8VTH6sH1vWmAU7v7S8DGFq4EWU1UzKtpp
	hwt5HcRLSUDQ0H8QPd3jbclJS7FR41j89Ztf1RF7vzPrnAN1t6Atlhg8p8WQcDTn9P1yr5
	aTCfva/SVjOMyx7gR9RtnVneKb8Ng88=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797922392;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Esmw9ahyTLCmI99u4vSS+RCD7A805aHD4pu3SSiM9ec=;
	b=nnuwZ81pMBF9PR+8sLYYcFBamaabkTUgmSLMjj93oTjWMRNElW5zGum7JKlfJ6khSodel2
	fxGoemIJn4WSSVwjBB3zMDJ9yTxaf5Kt/AhIz3s6ZksedOJ66TasfyrTrD06IjkZ8KFOWB
	zFvwSBlWKYxC0chZACiYJBueIfPE+rE=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=whu.edu.cn header.s=dkim header.b=B997URri;
	dmarc=pass (policy=none) header.from=whu.edu.cn;
	spf=pass (imf02.hostedemail.com: domain of 2024302183046@whu.edu.cn designates 162.243.164.118 as permitted sender) smtp.mailfrom=2024302183046@whu.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=Esmw9ahyTLCmI99u4vSS+
	RCD7A805aHD4pu3SSiM9ec=; b=B997URrisvuqz3kFKv7Z8d9vVoiteHStW5d6s
	HmJXnCCRkNbIVXR0ZuFrVP6/xgqYhddVcrqNUGB00qASdMTyqfvQZHBEv4g3Ccpq
	BN8OqU55TGpMDPvUFQAayccqTeJAFTOZ8hFU0Nu8NyJG0zN93Zg5WamCXLaJXiaU
	pMguxk=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgBnnxpPHipr82mMAA--.50052S2;
	Tue, 22 Dec 2026 14:53:04 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wBHTV0PHiprhIwdAQ--.15699S9;
	Tue, 22 Dec 2026 14:53:02 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/kmemleak: serialize scan_thread lifetime without
 holding scan_mutex
Date: Tue, 22 Dec 2026 14:51:56 +0800
Message-ID: <179792231621.288180.2459939319253603120@whu.edu.cn>
In-Reply-To: <aylaOYJgQz74oFxq@arm.com>
References: <179782980660.186134.4965535990944003511@whu.edu.cn>
 <aylaOYJgQz74oFxq@arm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgBnnxpPHipr82mMAA--.50052S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYe7k0a2IF6F1UM7kC6x804xWl1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2
	x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVW8
	Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAK
	I48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1D
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_
	Gr1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa
	7sRRdWFUUUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUJCGspRzUfzgAAsn
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CDF4F8000C
X-Stat-Signature: r6cax9qwgh43fbi6o3xnexs7pi6z8xmu
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797922388-321211
X-HE-Meta: U2FsdGVkX19EOt6wpOMrq3UMSaroMCxY5fExeAN5JbJb6d8tWLQqmjjCqJ3sb5NQtul64OKX9FLPtS+0S8gyoUBi5Y3WbKo6tcZYGf00hit5lLE4LFa58QfmmRi5ondDPWohjvZNagtH0IhDHj3Vg1E/pFmwxb/7ObYf0KopFeLfnEkMuH4oEJ4dwV3xWoWVIH2H++b45lqYFc0orUZvh/C8VAZQtJQaehybk/eoy51RxrI+dSoXPzJgupuiYp6vPE+Tf42gfhxM2xbUgjndQn/lgxgPmZZsforOtM+PtQA6/cFlINCc5yPZFgE0WhnhJvZU3utNmKsBiMv/ve0yAdrOZIh6AiLBN8kYrEfXx/vHx9gxAHYlH9txxyfxCpPf/WpRx4bOpP5SwYpeqgGIyoxTLAQ82MgXGNvGz9eSqYowNqiH8VAvjmh1IyzSef90eV7sGc0lnbGlhh66b2o3k6vypQF0tMM/8f9s14RusM4Hv0hJYHn1VOHub72P2oK5P3TKtsqfc6SVCwi45eMlO6mJM0RwWBWY2p7Vm25S8SzggNyCHtXQ6M48aTCCMsgIP3fkW9WS8wbItUH31AcucxsBYOWB3XjQ2wLgDUVG6cSszWII1kZ71+COj2z9iCU78QQrY3deDFSFHSeZXCqI0kn5EPzryDJrKDA+tOSoiJSEAug1vHtqNSSO4J14RWJa0+Q8qRBS3cEfzc5iklrqL/iRBe+pY2IiWT3m0XL0qiSJTQsyFHnXOcx/CGeIorxE7kcp26ynrR1lkpX0tEc6x44goaHA9g+Mu2xhRvnDad4Ucpeex0su+yRNLI4H/c+8PdbEvRakHEMp4ia9QZE3nnuoRlJ1hMRaHFpXcsD20YDCo1V6uPr6io1EuFDVtZVOOVXroxsg+6uT1tUEDGAHdv9tkbZolxW2st6lzhJzbSj0gc6NuQlqBnFfBntpFsWmzfoqrm0tJCKCC8HAI2T
 kxWYiIfB
 rer5UKG+SrJQf1NUOHqBG3cKJMPDzbvLANax30SN3GAXCKISeWAYr6PnOqL3wYueIYZFRV8BFWZZUpwbvoK+lDPTNOue1XoMKkaCC3Oiufgmrutiv1ia362qyQTQCCiqm1Cuui7Azkg4p/NwyaEdL033zwMC2BfY3xO11hMFk3RgniiojV9a6kQn8SkxyZQtdI7ZsQK361H9jeJQ160dyITaNMhF5LLkOI3Hdf5b5Vu0e/JjzIRyxqt6o+im5f9plPt9A56RBd66o9FrD8ARVpl0UEK1wk/jQYjIrj6atpjs9MSjxR5JhBF+KyLr3ZPUPYnlv1rvMZpUa2nBm6qGGsNg50pjRk+/fA+EOqUj6FXEyv4cKJt3A3OCxabz+cIkahPhlbeTjrLpp01zodSh9rwhm8dKlCd0o+6stC1QN0gDNAUA0LT7FcXWBbPECW4kXRur3yD7rmYB0PDxXcvN+bzznBLJUkOGUA61iMActpU1eTDlPJaCtMKIsumg//sxr2/vz7xErHdVRQTwzL/TUIiswfRrlm516Lj6sNexGIELSP2Y/g8Unm8C5ZoCge2qf2lYZet36LgTIDZWMjpo9xiwh+H+HDE7g/FMc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Catalin,

Thank you for the explanation! Using mutex_lock_interruptible() in
kmemleak_scan_thread() together with kthread_stop()'s TIF_NOTIFY_SIGNAL
(from a7c01fa93aeb) is much cleaner than introducing a second mutex, and
fits nicely with your cleanup worker fix.

I will drop my patch in favor of your upcoming series.

Best regards,
Keqin Zhang


