Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BD61606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 12:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVJKZpiZ
Received: by kanga.kvack.org (Postfix)
	id 594DF6B05B0; Thu, 24 Dec 2026 07:15:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56D8D6B05B2; Thu, 24 Dec 2026 07:15:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A99E6B05B3; Thu, 24 Dec 2026 07:15:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 28F566B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 07:15:19 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A2C311C4519
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:18 +0000 (UTC)
X-FDA: 85578771516.17.82E0AF6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id EAF37A001D
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:16 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YVJKZpiZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798114517;
	b=CbDWVIkJKUUdJ+zglnI+Aq5fwnm5GuFts1CAmyOMqKIN8KtfVcaixPas4Q6dQhhrFPYJ3X
	nG9VVnKoj1S8+rkfobzdCJ3myljXEitCpgG3qJebIB1G7eH34aOAxNMWccDcAvznO31fqR
	rD7YRGmkuDicnFRliiBGnwIbS6fcgEs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798114517;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JxaQ7YsdYTir3vHYMuyVkjz6I3HdBjo586MqEdZ2VWQ=;
	b=qPmEPx7q6iTnOgQV1KJ/U/VEZaPH8fRth8QBdUy75c0ZGrfvWMWl4/EtlRrjaEuQczhbeC
	9yMh5swdAZO1tPA9rsafqQUSAGCEkemSPk8EDdkZ5woxKtisZ5P00ZD30JRad6kOkDbWF6
	qClg4ezBNgWQoBBc1zQJ40KL2AntFHY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YVJKZpiZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 799CB61D5B;
	Thu, 24 Dec 2026 12:15:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 479911F000D9;
	Thu, 24 Dec 2026 12:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114516;
	bh=JxaQ7YsdYTir3vHYMuyVkjz6I3HdBjo586MqEdZ2VWQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YVJKZpiZkJ2jf7xGerXFqglyPjUA8RFp73yGcS/pH+/OYmM4SN6TkQ7b9CGeVtVhf
	 pel9mGw6j9meGtjvf+gZvWTCHbdRl9XcG2VfDY1J5oSG3fiCmSEHhqxJH6YD1sr950
	 zipZnfIv/mqa3PiCLJSC6VF7UHzVR9pwjC0vleWiJq/u5vLmFVElSrwm0fAAbjdrye
	 9zZN1pIy1/YH2ODRVAr82yVJTxu4/nNPDlSk+J7N65mOBzo16dYqlCTPOtCRXgMose
	 LrS6rB95+jiYfvNL3dIHYSgGPV1CoCNRyWTPT+z47Ftv1pTOWuO51gZzf5dvSQ7PdF
	 VZwbBf8s99Ldw==
Message-ID: <sashiko-outbox-287284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 03/12] ext4: use read-only dquot lookup in
 ext4_statfs_project()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ye Bin" <yebin@huaweicloud.com>, "Jan Kara" <jack@suse.cz>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Chao
 Yu" <chao@kernel.org>, "Mark Fasheh" <mark@fasheh.com>, "Joseph Qi" <joseph.qi@linux.alibaba.com>, "Dave
 Kleikamp" <shaggy@kernel.org>, "Hugh Dickins" <hughd@google.com>
Cc: "Ritesh Harjani" <ritesh.list@gmail.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, "Al
 Viro" <viro@zeniv.linux.org.uk>, "Christoph Hellwig" <hch@infradead.org>, ocfs2-devel@lists.linux.dev, "Andreas
 Dilger" <adilger.kernel@dilger.ca>, "Ojaswin Mujoo" <ojaswin@linux.ibm.com>, "Heming
 Zhao" <heming.zhao@suse.com>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-ext4@vger.kernel.org, "Joel
 Becker" <jlbec@evilplan.org>
In-Reply-To: <20261223115636.275396-4-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-4-yebin@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 12:15:14 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: bktcwm3kkmff11aoufffcqf1xukh8o45
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EAF37A001D
X-HE-Tag: 1798114516-496775
X-HE-Meta: U2FsdGVkX1+qvVMIUD+s7ONV3tigg88n6/PhGDlGu8QU+2j7ytzjvhVu5eReKnS/SuqH25EihvvUVp8DJj2fRHIL9J98TTr1s5vpQouxiDRbqCKFHDcmzLgimHXL0JfZJQuDXs3IVaJGsb/7cQmbBJ3iC8nE/9+e1C+f7vxAPrg1/q+TsoWl5/k86SiJEp2VKc/dRRy6IfEaBqp6phZLQizzeqiQK6Xdojtu5CW/prstdT0R6auyLJv3rhsSKsMEUgkB3DSDj/NCBgq/SE9zQ7qMVmmPVy0yb2/3jGkRALCjVZjDEaSAntNseUbMx0L9rM2zOFlyjKTTgizKNTkLFRu0UmvQgHkAL7hgqMIVBXcd+daHQZxYqxT4zLCSz0Kvd26aYsba2aZNVRcorUTAUDG8rb/VCUAAxrAr/ZdBsrfhHVnyHMrM8XNvqh31WRNQsjC7XkR/uIwqBs2dBWt/diqt2j/eAJqwRRfYDK7CUTnqmU3D6jcTH+ZH+qg0xpFRDq2AOeCRiLfPNvvm76os/fLsKi8aiy6zmYrKxl0Cg9dY0RYrmtQbJpgSFSrRpqC3M7xR+ffO2C6Akvoz67mUdhOObzzGz9b9JVZ8hfF8iLWF/WSxC0/+u0z8JQJFGLWeZDTFnspkrK1KcwVdwhVEB9/UoOfewNJhSTy4f8BcmOllzigQzgF9Yff5VsmJwRIl9C7uvow7B8r5j/LCLBA/pdG5XIdSQvWHkdgmLqX+Nfu4hYyVeOxInT702rZs7iIAkTAjOQf1ynC7CsvA6b7ZK5FJPhpaC80ygO01s+BEfuuMR8frfNB1q2hQ9raXgBhzprsGvTWkTLwLFR7rhnEGirWpg7ge8IIVeridynAF3PWVg3DaZdDzPhK5adD27EP3SESCsRwHRnE0bpYRtEOX0ZEnQhRJT0TJLB9uOaMrXtlorQIYrWPoOHB+MHuzLX6Nimjvfkinl/dxkC8pBW+
 YKY7XwtO
 paeLlPvNMzu9QBJqDC7+eEf591iz8CRscpvqVj02xoTyZsJx9eg06rGxT4twPpzS3mDbTQqtAemReySx49C0foRuwcst1YAgyeVs3IGhao3/UMH6poUaxjz7SIz+EXtT/a6FrFjsEkYZ+3le7DvRCq6eJkhbE8wMqrcvQKq+yxxeK2wQXzm4fNiMg+AKMpgjm1kR6+GC6CQ4Wn415DEJPlqAWZrZv1rMTJq0EqifZeDkp7ZQZA5zFyKmCF840Oio80Cj+EQRX+UWUF8FsXAySgPbUgfOIUapp20Et+81THRQ8WeOge0mPXDnfM4K3oCi2UsVHUuMCD6L5U9sHIUIy2QtSlHyNaEV0KD55Yg70kEh5HVFwcl89gr7+yRTxAK29L90ebG/nkIomS7OkBuDUYgzU/eXwZU0G1H3S580wDHKZpYQcSelLUJTmIQvtChHM+NavG0Nu3Jww9VKfm3oGZw1qqzKI4ba0AMqvzFr2tH59S85cmV1AhHwlyoLekaXAl0mF8vEiK/elSvG1G2TSEWbfpWYmM04Qs3rrxbLgcXGrCl580ujUSWodzidqHBoCizAu6rQ6TPG8JFzyAGPOiI98Uca1uGAo0/F8+a1Z+roRDcEo47TvJsetH4n4rtDB4niMmgoZ/a2eUP55lF7j1UmLiVYubURG5xs8ZmgpfTeHf161ILv8gdU8uEFoLKPTfvQuJS6fgDOYv6mjlDX1Zr12z88XCDQj1jNDrq+gXhVv9e2j3lhsYpnRfbzFCLknvAYwU3ahKCxYjRfp01Xb66gHqtWq7jWQK81iXs1xBnC2fVdQi7+/OZ/RWsiWo9d+w46nZnO5V/1IndppAtzCeiSwERaOGzglvXznvp7A5V0592CuhIpEmqOH59+VZXzBnvIshWWHZl/HxckCVVU3/WPBdBz7ex2vxtwhGD4RiJ1ncTh4jrNfZu9GHWzg7MS2rm3bgZa3afERQXI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: missing Fixes trailer for ext4_statfs_project() deadlock
  fix
--

commit 11575454364c6f6af99c7b48c84c48562fbe2c3b
Author: Ye Bin <yebin10@huawei.com>

> ext4: use read-only dquot lookup in ext4_statfs_project()
>
> ext4_statfs() can be reached from ustat(2), which holds s_umount for
> reading.  Instantiating a not-yet-cached project dquot through
> ext4_statfs_project() starts a transaction and deadlocks with
> thaw_super(), which needs s_umount for writing.
>
> Make statfs a truly read-only operation: use dqget_readonly(), which reads
> the dquot from the quota file but never instantiates it on disk.  This
> removes the deadlock; the reported limits come either from the quota file
> or from an already active cached dquot, so the result may still reflect
> in-memory changes of an active dquot.
>
> Signed-off-by: Ye Bin <yebin10@huawei.com>

[Severity: Low]
This fixes a deadlock introduced when ext4_statfs_project() started
calling dqget().  Should this include a Fixes tag for stable backporting
and tracking?

  Fixes: 689c958cbe6b ("ext4: add project quota support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D3

