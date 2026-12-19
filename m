Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04350606A333
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HU4PRiRS
Received: by kanga.kvack.org (Postfix)
	id A830F6B05CB; Sat, 19 Dec 2026 08:06:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A5A056B05CC; Sat, 19 Dec 2026 08:06:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 970876B05D7; Sat, 19 Dec 2026 08:06:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B64DA6B05CB
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:06:14 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 267C91C47F0
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:06:14 +0000 (UTC)
X-FDA: 85560755868.17.1D0E2D5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 60BAE1C0013
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:06:12 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HU4PRiRS;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685572;
	b=v9vY6C+eaxrN5cjZKPyEvz2qqykbbYL3dkVndNSeYHNzKuGWZaC6/25p7LTcU5NA1nVXBu
	MXp2SmKSWgZ1iN596tEcTRO5Mu//sKIPVFTZkO3Lt8SnUmQTnsf5e9uS31uXbKOHuQxOIi
	3L+v2Vj3Ccomc1KkE65ZEuf65GnQkiQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685572;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wMQpuHvH5aUS2gOTtt+r/JjTiDTQvMw8ZOh8JPZXjv8=;
	b=mEXTy4F5nFq1/zvXE7BiSP6/mef77MXrGdOH6uDhF/11esxb0tS0gODuy3V/T+PegwPvH5
	QwlReqMrIcKvrwAf2dqLcDFUk27LSQdnuCg2skO/azObRZIqu3RvMWU7A5BR4qXk8E1p8u
	irsVOax1cOh3NvuvGqoRMjjcdHtw/pg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HU4PRiRS;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BCE61602CC;
	Sat, 19 Dec 2026 13:06:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3C851F000D9;
	Sat, 19 Dec 2026 13:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685571;
	bh=wMQpuHvH5aUS2gOTtt+r/JjTiDTQvMw8ZOh8JPZXjv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HU4PRiRSnUjzOEzXrTLC2sVIFOcWueYp9tUahy8VE+0MuhkhaN06NTpwbR/UeeVxz
	 vEwEEV2l2PMn77rWX0Bi/bntVcH61iqsgcFQb8uj6U/wXokUzzLtHat05hwZhNaA/F
	 kNH/Mcn+cIUckgIO3q+IBslbH8qBPUjlcUK4f2Mlj9UzpGxUTPd+RDy79+csRQFQNi
	 vlEuBQ6C6/tPdtFcCgByInpPoqkagTMRt5uxEcl8r6NlIswjADIUy2uNQsWYBZFjm5
	 EfOgLshNiW/xCRRJ1PfHBO4YQOM+IGvUVDdeqzr32Ar6439dzhZtlZlTU53GhsdkLI
	 eXaRRXTFxOp9Q==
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
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
Date: Sat, 19 Dec 2026 14:05:58 +0100
Message-ID: <20261219-redlich-worauf-ansporn-e59ad71ccb32@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278599@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org> <sashiko-outbox-278599@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=343; i=brauner@kernel.org; h=from:subject:message-id; bh=wMQpuHvH5aUS2gOTtt+r/JjTiDTQvMw8ZOh8JPZXjv8=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoE5V+QgsOZ20rd7/4Xcc8MRLy7iQrmuli5mX cGgQlLo2liJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaBOQAKCRCOsFbVPuyx LYjRD/0ZDLhiksfLp59v/DcL1dt0W5fUTXQkmr6rzpzK6Hn4fetwwXyjaPUhWzv+egNbJXot/5x bV54+UL2i1BmNsPDV2ij8UTCc3uvURaeaGQ4dhfGx9dmKHe0lWntDcHPjyMgLZeda6goL0Xgg8M T4VT6wCEb3nfmaBRvudnJK0BwD1pEtmviu7UbSzGdD59ZZXj6Rg6xa7OPfkkwi7XRayY9i9M6Tn j16FkJ/Q35MDPVTc/n3DONCTArEI3FyfcQns5OCdyuqedKRri0ESbaw8Vm4tXLHJ7sz3y8aF48c chWN0BfzzOtkWu1rb366VN2BEU0jqQoiAto/iPeJaAGZB2hOO+U77f5Xhp9ILrAoABJuqF1UuwQ OS7I8XpfWvbG6Wfn3luSsWbQEcVfLkQBLotISuI2ttSNh79gYpMzyc4xN3D8mTxv35Y3aamdA7p BWBKXYxis1pDAUP4JGDYgJgEQM7uMwNQuUKo0ze2qdyCI+AFWbAsT/iy3joxiyvW14bYgTmVvxm YgY4OJ6hpnZH7VHP+WMfQRJpBkDD6AbZgJ0vX79C6bEc93nGAZJomW/8Nk0Gvl8oHvpkqOPcBh9 2bAWKd7xpOuOAqklusR8ck7jjhXe8Cg5AC9GiOL/bOvY74KRs2hAXehv3sc3faleQVasGC0//nP nyj
 K8YM9ZQL
 06aQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 60BAE1C0013
X-Rspam-User:
X-Stat-Signature: 73m3ffgdkug85e46szmdinsx5d14anny
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685572-380188
X-HE-Meta: U2FsdGVkX19rzvX04MVSdkV1PvlQkM6NNVcH7Ci6ECjcWzSOeq1EnwsE/Z7omJXLMWQWegJEOdMH4HopAuq5g6X9rMIBWR+Oq/Bvjp8a8FpamFz23jrQWuqurY7VJjTZ3fQIJnBaJLpIpLJCsJH/IP2nPBHVmueMp/SJ5e5SWvcoRlxn0XVhJMATMtnBj1aKLsgGS4jmsnrfeaIlbfJBqvA2eJfu1RbYAiIX/5hQGKhiSkt6Mk+/NlP4OJSHxT4P3BitXm7dmAk2Bg6xxCGAtBCY5lSuv8HMeJtzg3dTxFiwSEqQO5U3g4ibtG9vNuOakdqs2HnKjF1bFdvH8L6O167bAg3ZCG6CEMvTfx2f+z0s/81pd5oK9UHIP03ei1DI+m4iN4NOKELjWLwzarZKXIS+ma8tL8pGfA1CuLLiCrihoUPLdcwyFG+A6gouZNXe95qwOBjwl42LgW7zwLYikclDSwXMDRw+O488tarZ/LR7uDMi76ESHKHjlOJlCYQ8Iwv/wIUv0+mOhX8/OjpUeenCEG+V+q8ZlPPot19AhGIcb03suXIjt7w6GkJYnGl6aFRw9+lVUedW1LNi3HWqSD9Xjagg1V9KrIRr54OOXrzgicttiWs/jNr+i4jYHIQ+4nxaAZsOApLtkWzhsQeBL4pFoFapQvDTQDfki2iJkIePhU1qqTGho35UU+4Ks9DE1mtVerGyTpamq378WJ4MMZIhA8gJtP9dpQWC9wo+W+D4YnFQNJXaBF86QrFoOFWiISXoVdaZRETWiV8IzClRGgmS9IqXAbFUrNAJYY6s6/ApIuoz/0boYK4j29aIZFoDcX+NPGMKqilNAJOFwriJfaIipfrbn23YVeKNMRjeXhq7Oa5ex1TcFCLF8S6exKKn9jdaoHkvzA9tFi6IrUfHojbpvlJt+2kUfv6xmvbzEn94bQ8D1ywOyY9XkV1FVyWdLViCaW3LRchXMgYGcIe
 vknE3yPk
 vv75vYobmU6GpbFFfNEQFByvR2JnkJO7sNC5w+oksznYgo4cV0ZGeJsYnMVpPiwdzK2IQbo4Tpku/MLZJZe+NDabDh3zh+LLbofdHNtEuzl0w8hb/u3/jNKwwsBppsBHg505qlcXPd1tPkjsPsMpYfFDV5J2pqDx2RG4duX0o3ieZJI0X2LR9rKqaZfSfxBSCh82ed1hDKB88bxDldizUah6y+5vL4H3svmfn2OBMZM+t89PnIGFCsu/ipIlIeX2qEucArtvu3/Zs+7jp6blaSoLx3SygLr71rrDLUR+ua4uvb0cEUWBX2KQou0pKN5dae4vR5ihQ/kYaVt3WQiO8ZQRSg5t++8+tKsH/jwctctKY7rhTmapo260woeAUi8qRlXF09chF0IyQkQ9XJQo5lHthvq8EuXEzas8z7/l6XZWCHyt46Ylko7LzEmTzZJYzXmg2UPv3gO4un6AXeA1MEDL0f6tA5g6QsGRKUeEOe++o8etpVw5CYcghQuF2KyiRZhIwo9RYeR6U8ntFIPU9oNeJI3YLae2QC/M7qP8zpvpLYjePt81RPFbqZJ/tTGF3ZkstKDPWs3tpnX57NcPdRWlV5W3R8fT4SN7YhNWMB0TH9X4bxkmIoqKtDaJtW1bXgXqKF6S6YUiGqeKUnqigEnjJWDMR+57R6NlXs12t9/kl9kG3al1Ynnm6pQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:57:30PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can pipe_end() alias a stale end on 32-bit kernels when the pipe lock is
> dropped without pipe_claim()?

Yes, but it's harmless. The end it returns is still between tail and
head. So the call just takes data that was written after it started.

