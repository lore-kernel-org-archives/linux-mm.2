Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D73F2606A681
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUFxG0bz
Received: by kanga.kvack.org (Postfix)
	id 920476B05DD; Fri, 11 Dec 2026 11:06:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F7FA6B05DF; Fri, 11 Dec 2026 11:06:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80E766B05E0; Fri, 11 Dec 2026 11:06:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5738D6B05DD
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:06:11 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D172014091A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:06:10 +0000 (UTC)
X-FDA: 85532178900.10.29FAA8E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 2D583C0008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:06:09 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nUFxG0bz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797005169;
	b=zpYOcA2/J4alrgtsnqkyF41s54HXW8QUK9z7mn80KXXcC8m0MpsMlB2kJACVISgJjccPT9
	g/VHCo5G4Iy9TCvWzBR7uAUe7Yms37Ikv6vfJ+hGvSkQAboIYA8RHrxheZByOdlO8aXxg+
	kn7l41/MFaBia4Z3D000hB0OI545FeI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797005169;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5PZC/EHOpcZgDPAQIXM0MkNzOrv/lhtqTkkyAoD+ab0=;
	b=paLWBmKBFOmgZaoMeYyqGFt0z70fXXMa1P0I/PPGs0epnoZBnEyQaOguO8v6x9uuyZUr35
	Gyzf4G1gpYvScS+o56A6X/NnsXDJyYbq4hGmuRHXeQSfBbFMH+d04h6caZhjExeDJ2BFmT
	fL+FfdJpxf491lmmrKO92K4kvk6oYEE=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nUFxG0bz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5FE484028B;
	Fri, 11 Dec 2026 16:06:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12DBB1F01562;
	Fri, 11 Dec 2026 16:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005168;
	bh=5PZC/EHOpcZgDPAQIXM0MkNzOrv/lhtqTkkyAoD+ab0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nUFxG0bzZs6BML48oXFSmMfWdpMB+mS6LLTfHY8L3DDCZJCvArNYvLDpVt7paGHTd
	 7+XMLdvlsYRlpzP5v4GoFXImRZ+F2PpuLQAUNBuByLLCyAqBAlJN/aWgalcGVY4+/p
	 YtA9odbc5Wor52FsGMRRsw49IzfwaLMzbbRL+FaWe0wyc3ITTdQZ1VP3e8WpqpVYMM
	 rWZr2QLSJTLKKSgNH+lOqZdFX2hLk+QhM1dz/tVNHwrb57T63xA6C2rSI3dWYPohOn
	 O0bm0dgoRjzaGM9qE24MLpBZ/X84sTimVEEJMEWEFDLOkGqewORle2RAorgcJ+xbSK
	 KAYPzYtVDFQDg==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	Aveline Noir <jm5905938@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/core: fix pid reference leak in damon_set_target_pid()
Date: Fri, 11 Dec 2026 08:06:01 -0800
Message-ID: <20261211160601.95257-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e5ce8f2e-f484-4f2d-8801-cba2238c88aa@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 2D583C0008
X-Stat-Signature: 5qhff9d5qdeuet9pf4s37ag5nykmp58g
X-Rspam-User:
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797005169-994794
X-HE-Meta: U2FsdGVkX1+zEgPe+41wi1awa/ruMsfGrpJhqR/TWxpSXrqTRqD9gq+Z0taCfDqYv4wv9MnIaoXh/DIZUA9toZxhuHuTLdXw2oD9xGtgrW1ZsN90dDa498rnI9qxMwelFiPAYaqbUUxJ97iB77fUlgOsayastRkqNIXPiOcGeEnzOUIJ1rhEHwMyeGA4eWQ8d2ok4ojzk8Ll+wlnJeCQ525JNRk5VGAnPZcJV54saC/uDY/hDypstiSBesWQBldIudyfO8v90nWTm/Gd7LvkTgauuiZ/T1DFmBVDuPin0fOikT9bnU6yWc6BA6S234xSDwca9OCz7pXi+/K+0ruait/ib1q0xNk1fYPm+/arMEhfN0svW3Kf1V8JPgu5zoHlFBb6Zc9a2tvz8fkKzz0qSm94xW6T8Dl27+/KINP/WeH86UY5rK4Fvvnpn/V1Rye4gMgrXrp6bpjxZUhWSm3RHukJYJ/e7WscdRSAG0r8r8M4emOFTPjmfl3SaSPTCWfw7L+rMF5wlQshtw4WKI/QqpDFR0VSLeSa/Zo129BwSYRLD1tF+M10bn464HxF0GJR+cbQy7rx72PcG69adG7bfAAYRHIo2vF0K3KIBWxdOj73RVyMoyQNwCveh38d66I8JQdLRtkNyVRrEGnZdu4DaAvzBK2SDkpBKwXlK5D9egav5d3f7T0UATo6ls0Dz4yN83JRTXoMgxeV4gr2jeeklnTxnUVHRT4UQtEemN1t7rmP6nuY0Vcln4CoGjdDAp3h/TeWMFbLjahVBPYIv6aw0+AD7lkUHc+qvMcCiLaiRtmbOenOIz+RSTypdr1utBXayzQeH5r49AcsvPaJ2JM1iKQU322+n/VV9r7fzyzU/QYFRkBhVVODlEak24WBorFDo04/PGisbzxidS1zbNEfmZgoAKaLlb3NTAvODckFTKBMGTwtQZuwizgiUQ3bSBdRJDoSQDMS4NIuPq3kFSo
 X4ghiHF/
 Pn4LZZZSelkpdqMg9e3gB6gc1bxQDWFFapOkNR9pILJMbE8UxG/qW4uN4QZ+tmbAoNrw15v6n+MrUJAvjLo3qH8CoPkF1ztQM0qRrhdKiOpqNyYMeG+OjtnCEv8ZK1q+ebl+oLq1zldFzLQkkXzbg0a3dxM0xbC6G8iVVeJS6HrdGnNqvRD0jSJ75iaSdC6PhN2vPf+/d4hyoUJx2M5W2BYWVj++u3v86unnWa87r4Qe/zkOqBKo5JXYTPR1kG3BeFIpArW3XsxhukWqIaeN61+pgFxQGUC+QyDE6xrYH/WouMWvspQv3cW7/LSQMdL7YvyaCOV4WNw4HOvibYzyy8utG3ncWpFv0yb0DaFIvjB1rk3VSLtcV+9xL7CJrgctW46rNIwi26Ck1RfhLIECTE/QEjX8al/CBSuAROVvAxu1Fg040qxJ8Bf9d6gXaNNL7r9dEJwZSEC0EnW/VHuq0scfJ1jf9KHOXLI4l
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 21:14:16 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi SJ, Aveline,
> 
> Sorry about the late reply, and thank you the review.
> 
> On Sun, Dec 6 2026 at 10:38:45 AM -0800, SJ Park wrote:
> > Hello Enze,
> > 
> > On Sun,  6 Dec 2026 14:19:15 +0800 Enze Li <lienze@kylinos.cn> wrote:
> > 
> [...]
> > 
> > In my humble opinion, however, asking kernel-space callers to use some
> > functions with a caution is fine.  I don't feel like the rule is somewhat
> > really difficult for callers.  I'm rather concerned if having a guard for
> > unexisting issue makes me confused.  If the rule is unclear, we could improve
> > the documentations.
> > 
> > So unless I'm missing something, I'd like to keep the code as-is and improve
> > documentations if needed.
> > 
> 
> Agreed.  The callers can follow the rule without a guard in the code,
> and documenting it is a better way.  I'll send a v2 that only adds the
> kernel-doc for damon_set_target_pid() shortly.

Sounds good, looking forward.


Thanks,
SJ

[...]

