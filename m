Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDBFE606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oS1dcvmx
Received: by kanga.kvack.org (Postfix)
	id 364196B05BD; Mon, 14 Dec 2026 17:56:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 313816B05BE; Mon, 14 Dec 2026 17:56:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DDA56B05BF; Mon, 14 Dec 2026 17:56:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A2A9E6B05BD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:56:55 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 007F61C4026
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:56:50 +0000 (UTC)
X-FDA: 85544100222.20.BE76F91
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 2885640012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:56:49 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oS1dcvmx;
	spf=pass (imf27.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797289009;
	b=JuPSaHp70eErbeDl64clLuYCITfdsVsTs9nn2MwTORmzoi+6aO6TTBJpmD943BCMrjcyXk
	lTkt+sy5lE2uNLFU6Qddj+KGPseCglzqeIHQL+xvYjSJi4feisvVfN354zBZPIWjSzU7HN
	6NbZF6GyHBZVM3ht+X0+SXsvxlCBVtY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797289009;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3A/g2cLflmPReWfY4oT1B94HhefmEVPTqwr/g56VnQw=;
	b=SGA6U8HeopXFr+g8vsfPcZwG1O4EoV+hegBUmxRHkQm5nG4s1TXxeyRHyc1UHSrfYTBN3Z
	v7NHY8SGDexWVZXL0Xpiqqb9YA+LwB9efu2DtwnksqDEjOEVavKsEkKvhmXr6ty0RLbxK5
	NdAxuLIpDvZgTUJQNJupcX2JgPnkJnw=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oS1dcvmx;
	spf=pass (imf27.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7C09943FD5;
	Mon, 14 Dec 2026 22:56:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4101F00936;
	Mon, 14 Dec 2026 22:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289008;
	bh=3A/g2cLflmPReWfY4oT1B94HhefmEVPTqwr/g56VnQw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oS1dcvmx4WaAIff1cIY2Ixd5GRpyPhFMdRbMV1vm8S7FDKYogUOPTNfVwpK3BFdqd
	 qjjwGGS+GJLSOCahfIvjlsMuqmKdE041xW/iMhQXxLPCxaRPQ2z5EqPqqzAfiWwj2O
	 yLucAOLNJfRnbfNpdSgUTz6IztoDVq50yzkDJ+fyZzKOPgK9prmsYc+gkohAsDguSy
	 n0bIe5x8+y/IB9Ja+fSxZBLktnyqAxHqMZV1QFzG465vSXg60Z+IJjagep24xiOVai
	 3NW6D/IEXfXkw+b7cbfvRUiNrIABXxr5g9iNt4usjOTM3l0UQmgzfTtYqP5ykAfhW2
	 XonwOGZWmKRXg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 23:56:09 +0100
Subject: [PATCH 5/6] docs/vfs: document where flags of an open file go
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-fmode-cleanups-v1-5-5ca8e0129dc6@kernel.org>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
In-Reply-To: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, 
 Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-mm@kvack.org, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3472; i=brauner@kernel.org;
 h=from:subject:message-id; bh=pa97FoaoM2MHMT5rtvs4ZPtflYOi4eNJBRTEIYT3ZUM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIHQYencQIZWGIAWAeqWs5BOIvpsJ0SdjPCZtR
 EOZQ5l9Y52JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayB0GAAKCRCOsFbVPuyx
 LUshEADHdHVPEVwUuygU6uosd/O+ZlOv/p6L/64b/iupUUAgvhcY+WACjZ5TehCU3EtaMtii8ps
 +HE2N2aZ4winCh3dny5wQnowKLyLDf0GCjW4kGasBCgZk6ixGXXRMBgheHNwMXgY3OtBt1B2y8Q
 +oWUCstYkWUAaL1bukmjerob5OKY83xg65nJsLDLKB3eFMtywJB/hsQhcGGzhn+YAxE6fyNiFk5
 whhdqM8d+VSseO/1pLgvmJmm0dVEQ1UE2hYeA8kyjmdZTLnJ1+OaaqCYeU6aSybSAdpkzzxAEzY
 riHtI9LNL0oogQjreu3D6v3zLTpQbJPDldFzkThf6kOYtvmj4uSyASnmwxorSy4SfVbg6oLzEcj
 sM3mPCeo5Xwe+R0hkwORnwP1Eul8qYxRvV657pamXqwzVeJHTUR1d1u3ELrYpME4ijq7qzNGsez
 huNE1zUxNDQPDU1tSKJu+gmP3wy3jgR2gWoxDWIsM4PWTjSVGogRyzTkpP+qRCQOmh45D2o7K9C
 19yfiMUXQSCHgfGWjxxEb+C4cbxOO1QQe/7H1QKx5Dh80zqAKSEzdHdqOMCRuoXCiYYYJRNk2IL
 A8gqrOnYeO2Vbvcgl+OQGlFu79Ef9/yQib8chUinohiLZ2h0MJtnWarm9t74LGcSzFAUcAe0+/h
 8FR67IiPhucUjDA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2885640012
X-Rspam-User:
X-Stat-Signature: 3a5dep7nzryg7mj67bdez6bcajzaygbr
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797289009-272834
X-HE-Meta: U2FsdGVkX1+BReW/k3FN0HITAVpCtBUPfVbIol4aeiJG4FJ7F53s+wzmq+Ha+aTTAZtcDM1Y/2MbXTIwFl3ek7B4wVNSHD+UDd70t9kzh0YIOL2Iub3l+Bqyb0En31Jm3NsIUaIBd8jyereawGNdEWFDGtKSo+/9Eng+PuLQaFBVft08wBisgfNGRaslB01v+Dthl934HPLP+CNyCLdZyDpW2rTBSEt/LCcgyusgqpCrUxpbO8tjq4QyRzmPQIn7XrEadQzCdOFXScdl14SHvRmWQ7zzZ7f8eZljPbBFv77EY1yV6ZiTkl7CIgDXPF7ZdUAXxH7DLlIbcvXp+LubjMCGqT1S8E2O+7k+Zc98DmGxdm0veYhXJHC0ij0yxPMOfvqqkgX65rHTzTxpDVdGWCdB2tOluiRENixIIZJgSmMvikRc1/uyYcxqV5OKJqOLkuP1sBZMQPvb5rfZMlau6LWm4x0PU038aei+uRh1wvddMGcgKUh089nCA0JTdvw2o5B+FErfIHfDLObr+/BPmIQV5RjfwoygWBeCTMMVfIh7IitOR7SPV8ampdRPjYnhRCXCcfreEX3Xec0CCUQHFtxMgI6eGHs7di+DYg/c+Sm4lBjkJXiOhzv1TMthOU6LKwSPDOpGk5+iJc1j+vBGOTQtMr+P60Oxzj/nKeaQuiEDkxyvocCOEVv0K8wON3a7kp9dtSv0FOuuqVnWO2O9MECZSQ4BbI579XMvqeOwadJdiWBypzQ2O9OgrsCT2UOnNHhPdh7VY2pNaEZUwh4g7gJLb5/hl99bSk45uH3Hynm1qjReSIvEVdNqa6YZWZGxDFHC7OZL1StJYYsNnvhqbJNaSE3spKQfhAZ6UOFb4MI+68ca/Mwow5hEnTS+1LpmCF1qrZWfdw7yKeFZm5UNrQ1FSG3FFQqBDhyjfadUrDk6VbUVXPXRR2BvSTC6qO6qJr0eR9QxcAB2iWGMghf
 UMr9mbCu
 py3sXgWX0B5D7ROXrXtYISZHaeOd693c8qvf9LWMJIafVUUovlw+pZcveMlo3daVFFruM08vEjuVdeYZ6Ex3t/ZpkIjyPnZKhZ39wlAfICVmg7Z0QzTJSx+NrOf1MfSwRdcuL20Lw2W7MafyMWAFpaI2QrEsyJ717IPNd70KsmCaR7/Aj30Mkae2cEX6T/PVQOCUHqILafAeH8UDeuT33EjPUMTmltth9xkV6guYVvmundbE2SB07RGpgo/UoC6Mimdl90Zz7gpqx6KxCXo6+E1uFTgvyZRvZmc7a0XTc4TRYFBUQYjWKiS/AZjD7lWPvVacgRjM8s/Qm8h387OL8NVyCUFgEMY/l4kYzjUX+uU0D4YxuzkUXaios8XHEtu+yXcp+mVb4NONrsh7dt9/heWemDDqkJ1IoLkUSyVpoqf7iexZNgEZQh9WRfK5+QUSBpYQ5S0mekc7Q9rxZJgDp0K3iDHl4mhXr22ik
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We keep getting requests for new FMODE_* bits for flags that have a
better home. Let's document where a new flag for an open file should go
so that FOP_* flags, internal open flags, inode and mapping flags and
private_data are considered first.

The examples are the requests we got this year: keeping the mappings
of a file out of the reverse mapping, telling ->atomic_open() about the
intent of an open, marking files that support dma-buf I/O, and the
directory EOF handling that ended up as FOP_DIR_EOF.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 Documentation/filesystems/vfs.rst | 48 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
index 9ab182dbbd73..5c5df3e74cd6 100644
--- a/Documentation/filesystems/vfs.rst
+++ b/Documentation/filesystems/vfs.rst
@@ -1201,6 +1201,54 @@ in the filesystem eventually ends up calling the device driver open()
 method.
 
 
+Flags of an open file
+---------------------
+
+There are several places to keep a flag for an open file and they serve
+different purposes.  ``f_mode`` is a single 32 bit field that the VFS
+tests in hot paths and we're short of FMODE_* bits.  So before adding a
+new one go through these questions in order:
+
+1. Is the flag the same for every file that uses a given struct
+   file_operations?  Then it belongs in ``fop_flags`` as a FOP_* flag.
+   For example, FOP_DIR_EOF tells the VFS that a directory can be
+   parked at a fixed position once it was read to its end.  Whether a
+   file supports a feature at all can also be expressed by the
+   presence of a method, the way ``->init_dma_buf_io_ctx()`` does for
+   dma-buf I/O.  Anything that can change after the file was opened
+   (O_DIRECT, the layout of the file, ...) has to be checked for each
+   I/O anyway.
+
+2. Is the flag only needed while the file is opened, e.g., to tell
+   ``->atomic_open()`` about the intent of the open?  Then pass it down
+   with the open as a kernel internal open flag like __O_REGULAR and
+   don't keep it around for the lifetime of the file.  The internal
+   open flags share their bits with the O_* flags of all architectures
+   so we're short of them as well.
+
+3. Is the flag a property of the inode or of the mapping rather than of
+   the open file?  Then it belongs in the inode flags or in the flags
+   of the address_space.  For example, keeping the mappings of a file
+   out of the reverse mapping is a property of the mapping no matter
+   which file it was opened through.
+
+4. Is the flag private to the code that provides the file operations?
+   Then keep it in ``private_data``.
+
+5. Is the flag per open file and set or tested by the VFS?  Only then
+   does it belong in ``f_mode``.
+
+That leaves flags that are per open file and passed between other
+subsystems without the VFS ever looking at them, e.g., set by a
+filesystem and tested by io_uring.  None of the above fits those.
+Bring them up on linux-fsdevel before taking an FMODE_* bit for them.
+
+Flags that aren't open flags never go into ``f_flags``.  fcntl(F_GETFL)
+returns ``f_flags`` to userspace, the values of the O_* flags are uapi
+and differ between architectures, and fcntl(F_SETFL) changes some of
+the bits.
+
+
 Directory Entry Cache (dcache)
 ==============================
 

-- 
2.53.0


