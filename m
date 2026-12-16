Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C30C3606A338
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6WMBkoK
Received: by kanga.kvack.org (Postfix)
	id CD0366B066F; Wed, 16 Dec 2026 15:48:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA7A36B0671; Wed, 16 Dec 2026 15:48:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B97A66B0672; Wed, 16 Dec 2026 15:48:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 926E16B066F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:48:50 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 169D1C0A08
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:48:50 +0000 (UTC)
X-FDA: 85551035220.24.1C43F3A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 65DCF1A000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:48:48 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B6WMBkoK;
	spf=pass (imf19.hostedemail.com: domain of dakr@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797454128;
	b=AyWtqC67r6goAmKF60lBOcVegeYgtSX0lsy96N3ipfBWZvKShvXBc22r+6imby/lK5FIIe
	YNPMWWk8b88tLwNSpwVLMdxqPMfM6k6JmJKz32GCMkAcWv1CPxvJAgHQhDdKKis7mtHPOr
	yAujQygFvSjtZwNVil0MPg438yZgpPw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797454128;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8lfmtfdftO3N87Ntoph46o3NZnDMJKc8H3NIHXU43FU=;
	b=u6ZlFYtsLFFYxGgBQSj0iarmgIDnthRMLZgpse6c1RdZYkP4PQyqqoSIQ64Mv1bz7YzwLQ
	B+Lkwsf3x2JMa5Njz4sQyfS0xgrdx24D8rlZ2oYfsZ6fyhYC9+IZIiMXNx+MEzVSQ2F5yC
	Qm0T/VFyWwKO9Cq9WitzsK3PXWu6PBo=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B6WMBkoK;
	spf=pass (imf19.hostedemail.com: domain of dakr@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EEEDA60612;
	Wed, 16 Dec 2026 20:48:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A929A1F00936;
	Wed, 16 Dec 2026 20:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454127;
	bh=8lfmtfdftO3N87Ntoph46o3NZnDMJKc8H3NIHXU43FU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B6WMBkoKedLDL3xBaOAhrDk/BT3xeeWlbrxB+uBWplEjCU52A7KefaqcoGdbDXc9F
	 E/cg4ddjKubBuKLwDvlFh/igoZmkiUO3gk+UsMvWWM/Ry37UzKWNdyD730HS2EuAtG
	 5h5DitG34DB1T4I/ZOB9Rv+t3ulioCUQ0eXwBmOAoG71HUScVZH3yTuK9TWE+QYU8l
	 MTYRWZ9lk1L4EvEm5WPWBoeiTbjq9VDlKtE+QWCSZjGIWRL2dtuDTiaJjMImjpaCq/
	 CuBY0gt3ZZVz9PeDaGVrWlktPjk8MlWl27uKmWYMWp3tKCkEWzEQtVi5+dUXhDyE3A
	 rdCc0iCGzptHg==
From: Danilo Krummrich <dakr@kernel.org>
To: Simon Song <xinmengs@nvidia.com>
Cc: dakr@kernel.org,
	acourbot@nvidia.com,
	kvm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	nova-gpu@lists.linux.dev,
	linux-pci@vger.kernel.org,
	alex@shazbot.org,
	jgg@nvidia.com,
	yishaih@nvidia.com,
	skolothumtho@nvidia.com,
	kevin.tian@intel.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	ojeda@kernel.org,
	alex.gaynor@gmail.com,
	boqun.feng@gmail.com,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	jhubbard@nvidia.com,
	ecourtney@nvidia.com,
	cjia@nvidia.com,
	smitra@nvidia.com,
	kjaju@nvidia.com,
	alkumar@nvidia.com,
	ankita@nvidia.com,
	aniketa@nvidia.com,
	kwankhede@nvidia.com,
	targupta@nvidia.com,
	linux-kernel@vger.kernel.org,
	zhiwang@kernel.org,
	zhiw@nvidia.com,
	boqun@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	work@onurozkan.dev,
	jgg@ziepe.ca,
	bhelgaas@google.com,
	kwilczynski@kernel.org,
	dri-devel@lists.freedesktop.org,
	peter@colberg.org,
	"Liam R . Howlett" <liam@infradead.org>,
	linux-mm@kvack.org,
	Lorenzo Stoakes <ljs@kernel.org>
Subject: Re: (subset) [PATCH v7 0/8] Rust VFIO PCI support
Date: Wed, 16 Dec 2026 21:48:29 +0100
Message-ID: <20261216204829.3478065-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215012447.2730289-1-xinmengs@nvidia.com>
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 65DCF1A000B
X-Rspamd-Server: rspam03
X-Stat-Signature: jn38kjyrcob4xgeiqyziucfj34zd69oh
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797454128-355663
X-HE-Meta: U2FsdGVkX1+YykgkGdYhb1gYKHp5PzNtL+qxY863gsuhNi/HSaa6IKcZTqg56cr3KidbdLqhfL68pk7L5v+I3J0eo1TN655NiKu4FMUqUBV7RiCXb9zL7PwJFiv+5cep3v49KnfSJVFIU7MJoVZ1SzJs2rp4qUgz25GxabcJ8gQZwzBtqzGUsAAAcxDVEfwxa7Ld2QV1ROBVNMWDZlz+No+7VKuwlAkAsXEiHjSN4/LwzxAcqD5N60H303XkP3iHDLoG7dBMwN8mBlFLHol6bsFZfeK5G2P0k68uUzYnEdWy2ZocDsdxn9QArNN61L6wezBZbOVODlo4yrGjK7E9QRmQ3yOPqOe/Q4xMflNx8i569Jb9rgFaXhMLTIX60Qtnfft3cjB0t+vnIysFaaNeJBCa/rxrIpfBVB1sMjGv/n17yy+A3y6pMqsdE9cT9aP/Q5XB/nbyrzmOiURwXYd+UP7nxG8xBME9sBU/r7rfe+UkKJKtRUZemRiJxH0tNcmE7c0uEx5rdu9sj6mKREAoP05U6AbOQ21I1Q3vLKLbdtY/+DfU8AVoygGkajhk9qqalfuAK8CNX9xc1nK757oIcn2m1UFwSvHKSFgse0bU+LADcjJoiJxVxADtWQoGcD+Maqn8PCadhNDfAA1IIA/OnsOOQqySK0CT9AC4rl1dCTlqwJF5InY6Hwl6OqmjXWLerM2ue1Ly0+ilue9QQhxR1Z30mqld1MGEU25z4jTaNdPyhgcoE0bCxpcAcQFG5+AxBpMJKm1hYslgZA+K/dNk6D1ojvgHH8GD0LYI+0q2MVU3lfgSS+DYPuvqV0N4xv/JpYZQVLPAmrv1asmtrTL0k+61CEalczs5KiVgFFk0z7RNIce4bkvGyFAXJRoMy6ERRKJubJEnqDv825YmVCP1Gf96iB3ANjzhbqYE74ubx1fgZTWdr99IK/kY/yZMq3PnlUZ5Vv7gL1atN71RnIg
 cDe9t/6Q
 guLQBbYAY6vv9uSxYbyoe/mEUEigdAufuudX+rzMZhEg+62+fUvRhuEzhsy7PY+KojNJVouE9uhzrZyvAEBBMS7fgVg62C4GHAfufEV5gi5kn2XMh/FIBGIKl1wcE2hCmuN0Fj2iSg3ALoVcP3BSrSYBjOgjWq4+otHDE/7MpBwBajSClWIpXSn8IjZA3aAJFZp10ExMU7ZpzVMZ+qXIM3iG8WMRiAeV+PAbbXYu0OMck9kcVR2/XeiOU82Lx3MgZPSbXoYeUK0byssKyNi4Er46XMXth69b391qWttYhKLiVblyO8HYmmjBEtrcWIp+pXFNmPLCuRRtnQvsZwZcnod4JyIcR7NWiA4nmBd/l+ecBRRS8NY+C6kCYA9AjZW5/qGLoh2KcDxfqS+H5FJOEJHU5/Bem825oWOcI+SF3Q398+gN8lnjKIcs1a9JuetMii5rAn2eUYsnCLihgq7kHceanelNE452vx26uXo2Ad0BBpuYJPINj/5WsNO1qjTHw2pTju23YOXwjJHhuNCgCbefngL+KNJ8eI3j/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 17:24:35 -0800, Simon Song wrote:
> [PATCH v7 0/8] Rust VFIO PCI support

Applied, thanks!

  Branch: driver-core-testing
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/8] rust: uaccess: support bounded forward buffer traversal
      commit: 46e8a25b00d0
[2/8] rust: vfio: add common VFIO device handling
      commit: 69f9d34f1a01
[3/8] rust: mm: add VmaRef::size() and VmaRef::pgoff()
      commit: 2bc4d09e9618
[4/8] rust: pci: add a conversion from pci_ers_result_t to ErsResult
      commit: 812ce4039cda
[5/8] rust: pci: add checks on the driver bound to a device
      commit: 497d9fdd1111
[6/8] rust: vfio: add PCI variant driver abstractions
      commit: d7144d6ba5ce

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are in the driver-core-testing branch and will be promoted to
driver-core-next after validation.

