Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D27D606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUVvS6qW
Received: by kanga.kvack.org (Postfix)
	id 29CB46B05E6; Sat, 19 Dec 2026 08:10:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2745E6B05E7; Sat, 19 Dec 2026 08:10:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18AFA6B05E8; Sat, 19 Dec 2026 08:10:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EB99C6B05E6
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:10:04 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6065E160C3C
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:10:04 +0000 (UTC)
X-FDA: 85560765528.19.8D26DC2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id A2161180009
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:10:02 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gUVvS6qW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685802;
	b=J2prfn8p9nmLQ6+u4dlckPMq1acm+WjnfU0ilH99IogUyxJ9AQ7hdM1OavWRJbs6cXzhyA
	ZKTP2Yo4iZvPMD7H5B/W34UeFJiFm3cjdog7bdscxfE9PJbeX4c5TQeZNoP/fjE1S2M2Yj
	6+nkveh/WyibNn7vFrvYLyLKPdrc/ZU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685802;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4XyLrdibdNpi4FUF4ZbT0ioSGJIb0pGTK6TezDOGZ+g=;
	b=XKL4I1CxFU/EoFOEPeTCWo9TQtH+kmRugAWxTybJxIOS+oYtlTwimJqpZKsmv3Ndvt+R8x
	XwlmS6dHKpZuccajwQoe9bovmqXxq6oKWUx1UIMO6QPR/7FtrccD3H4dNqB2z/1RExVybw
	cGdrPugUIFHnBDMzQOAvPScvWVmDBWc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gUVvS6qW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C982B43426;
	Sat, 19 Dec 2026 13:10:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A0EF1F000D9;
	Sat, 19 Dec 2026 13:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685801;
	bh=4XyLrdibdNpi4FUF4ZbT0ioSGJIb0pGTK6TezDOGZ+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gUVvS6qWMTsIrw+Grk4FHGIZOQ7gQ9HPghvDVloyzEgkBqCIKCRXtVKJBQMbd7DE2
	 JSBoUJXW+VkNNTnzIzBCffhw1L/PDEcnonhiVMQ8drPUL2Tdmp+lJYZv/FcPKfEd4B
	 Dhko3LUfBVXfnKmtOLe6RplFUV1wSBtfqvOMrRKL95iWYmQtK6YUevgbp2vfo431A3
	 nFNM7/JbT05m9eZzaeyFyDP2bEezn9kOPJnJAGlDbfY4FbOL5cVvz4pUpS7QKS32ys
	 LwmLkcBa4B9oQj8pvYU+F9oO5Ye/qerZmwFOx2RVdFttvvYoP8D6s2TBJZ6mNeYlCq
	 BvyapMgqInFHQ==
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>,
	"Linus Torvalds" <torvalds@linux-foundation.org>,
	"Jeff Layton" <jlayton@kernel.org>,
	"Chris Mason" <mason@kernel.org>,
	"Josef Bacik" <josef@toxicpanda.com>,
	"David Hildenbrand" <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	"Alexander Viro" <viro@zeniv.linux.org.uk>,
	"Jan Kara" <jack@suse.cz>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	"Jens Axboe" <axboe@kernel.dk>,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 60/83] fuse: allocate the buffers of a splice without the pipe lock
Date: Sat, 19 Dec 2026 14:09:51 +0100
Message-ID: <20261219-kinowelt-artig-zuspielen-7fc827cee26d@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278587@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-60-363587629cf2@kernel.org> <sashiko-outbox-278587@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=511; i=brauner@kernel.org; h=from:subject:message-id; bh=4XyLrdibdNpi4FUF4ZbT0ioSGJIb0pGTK6TezDOGZ+g=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoIgCPeZnxc8+f02yk6dUi0FeSOpPiEowCepc ursIHYTygKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCIAAKCRCOsFbVPuyx LVG3D/9NhYj1tzNG8pMOHUeBthnll5UN/HcVC5qdFHWFXaH61QjxzVzzLMos8UrwHWaTKMf84w1 sh6jDA47aX51amrM6WAeiW2av4xAbmEsnHpTzLcWpN2ClLxpymOZROhAZmeFQD2Vfyo6Zrba+EM 51tCBg01Sizgm+MBlRV3QRyuDtq8EB6qXYPzCdFK3SxV3kaZ9GWPWJJLk5ZtfTa5LcOe/KXIp3k RtR7cKNgrxVXEU9F3RnVUUb+NySB2D12ydg3v6O2gDI6h7hRsO+9cSkd7nMD0hbz4g19rrQEZRL KM57zdvAaR2gljPkeHbYsJ9B6jAIRVApFN+FO2XhW2x/7BG1d6fnLDCSN17/9kn2fo2LHqRVCHZ M+yEG5bR1k0/8F/6jITjHLFEYVUC/oOP9WQu+FH/cLmxg8Zrnh2elqjENapJcnwHtYl3pY0ud4m rB77X4L3fIqmDAyLmvplYpu5zd9R4WUsps6NgREEm0smcHi9ydBD157Vv1PM8NBiuHF+S1aHT+H I3SGFbtnv6OkJFwdsEAl+uD+qz8Me8HhdIgq2CdAEbmoED1ugiG2t0zmB1mM5gurEEem+Cn5Rfc lh8dt4etx9dnMGZQrY0PPI7Cy0m/2Cjsfx6kUzPOjpgacT1FDIgn/TVt2nz2B4oB5zLKjqnQeZy AWn
 3GvSIAPQ
 ZLMg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: tp6btj8ye9gebofegbcoixwwsnnzkyx4
X-Rspamd-Queue-Id: A2161180009
X-HE-Tag: 1797685802-6722
X-HE-Meta: U2FsdGVkX1/zr8ewvQLVA42JmNbD3Ot2FMwN008Gg0GU+w7IqEGPIEImAWVHy/0a7X5ohtzo8BYFnDHxpCb/onTQ6RXtpJSiEO9uYObna9hDfWl/6EnrUt0PssM5C4hj1vXb1ZH5d08zK/NPmBLCGzY1BvRCCcwv/JP0JARo+MxuOuByOFJYy5vYc5SyP/JYmaeUMpNUFlc6yVwx3uErS4mTd2+I8G8VM6+NUIRjspqg9EbcjMJ+GXbb1o0UgFiMIT6zQ1PsmrtJ4ovZ3Y5oF9K6wy0ZXPLr2ZXzIef6gFiZUmlCWg6FrqKsMPUlOij6YNhJqfGAc/eNLD2/jYsN7o3MvKzFEAELhnPfh4ojCckxkZIzVAZmcW7WrXJSFlTfhJWpojA0Yrr01djFy9OAQ1pnaq617h30XE1ZzRo1IH2dwHCM40kCv4zoMnwGA44qG82b/j6+evoRjigNrN7cNCO0XfyIHg2mIOUe52DQjUR6+UPg2e0z7J5dkEmLnTUFCLPGJGtmmJThbukoLbFJvE4j9Ulced96J1FTcfABZilrkqO2jV5vYxmzR7kLEVBgn29HYdDx6dRnKVx+Tw+eJoHhoWpGbkOqcIE/mIzj8ZrSmKnOAChqNF5c4tOmNa92RtX4OMzDyqnTyniIaAuy/qX4ozhah7aNfOb0QhUp/xuLHL25UtZwo7QoZC6+11tMM6szfxtqZLtJt/59BApJGwV27m/87J9g2ztgHpOkb9mAhRLSauMX7HU3hmS5zdqulZqKd3qYHypbaT2Fu0ypSzlCeJDsLdCaCmF1SjSnJ6gjpzbyKzYg4MSRmTkCA+s0auvbqs2+JXOl04xgfl26iQxd2KRUJOPKPas/Aaj851VAFq1DRrQDiuIMTG4JnyZxdIDwkeoJbufMiCEMUNTCpqFR7WPV/WFWtnutOuYHVmBucg29z0+HP+zHfubea9HTR3oLjCNZkf9q9JuVjTJ
 L65d/t5T
 X/VdB6LnKEzZSSHGLgb2zA7qXmNtBFC0wpgBGtX/pBbLZtY8yoAfD6nhvMnpLZbYSk4JKIkfr27+4eeqd2XZ8Q2RwEe0+neqFxPLxO8TOfgn8ILmAYCo1t7xEm40NtrHxco0+Ozved/BYp+UbE5dZME4qZnWankoyX25UzJri3VLnyk0yNRurjS/oYIVNDmDLZqmfc8r+CdBJlEvzLe7LXqXilp1oPyuH4wwYaZu9jtOb63ylPYCVSB3nxSgDHqNhDNATcum8BIh+glKOhAUcI8jtx3hBk3W2CaigMPxuthgh+exkTMgh7QnzHB0LZs6huA/eO1n8IghmVKUDfraNJNdq7Q545eZKRmZ6ZaZlkSvlPnqehB7R74acpHfAV59GyKGOqz29JfHRiYxuz3hpx5hYkUNVtNATzK3LCfWg0XbpwpDYKHlW25vL3Qiu7iswjuuQAkS/IlbSZOBxI87tL3Ks+AgeFKTm2S+qmEuVkc2SzRHMxDkFG7z9nuUwaMtCGh70VS8ABVfo7y0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:54:45PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does allocating bufs before pipe_wait_unclaimed() waste allocations on
> contended non-blocking splices?

Only if another thread uses the same pipe at the same time. I don't
think that's worth caring about.

> [Severity: Medium]
> Can linear growth of count here cause excessive lock bouncing and
> allocator churn under concurrent writers?

That's the server's own reply pipe. So it can only hurt itself.

