Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF6CE606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 17:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTRrpFsU
Received: by kanga.kvack.org (Postfix)
	id 02A6A6B05B2; Thu, 24 Dec 2026 12:02:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1CE66B05B3; Thu, 24 Dec 2026 12:02:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E32AB6B05B4; Thu, 24 Dec 2026 12:02:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B6FC56B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:02:52 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 34613140893
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 17:02:52 +0000 (UTC)
X-FDA: 85579496184.09.DC6D368
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 724204000F
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 17:02:50 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CTRrpFsU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798131770;
	b=Kw48XbILrTgyn+QANuF6Bh9fSSHxu80OMfXH/gUyRjFe4ScWhmRHbPlNKI+Q8MS7OU/ERy
	LanZPTQyDRAH9Dgeen47JQ40OVldJavHJZz2EJgFrmTrfEtVU7vKUvFK0xrbqr5VRUBho1
	Q34az2/pVyaEdJhKyb+aNlZfwXa2xDg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798131770;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b4CNQoMstk2E4Whlumgo08goJbT0yMUDP8Vr++f0nLQ=;
	b=dq35QDYEgSJYpAO60rjSmFtOp2akbFlSrY3/VOBNeJGMPbTXgktReVLAFx5qS+oW5dt7oB
	hW35PHNKQbteAl3I4rl491TEoLP0S02AKA3IvI7yu+S2M/0nucjPQLO94XvljZEKxVfqRT
	DfBkyzbA/0tAMQRswo23GoF7GeZKKkQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CTRrpFsU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B876F44805;
	Thu, 24 Dec 2026 17:02:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCF5E1F000DA;
	Thu, 24 Dec 2026 17:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798131769;
	bh=b4CNQoMstk2E4Whlumgo08goJbT0yMUDP8Vr++f0nLQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CTRrpFsU0qWCGdor63NkRL40XNj448Pz6Zg+2msgpBfz/zNConV1TtKBAK34bcheX
	 RCBw1PoOJmYDBHBjBC3sGw1ZRuhUJhlu5dW31j1q+jhxJ8TWpOYGEM/m4ZP/uDUYbm
	 vT/kWMKbXKlBt4/Lkfsa5qc5JTEeYVHHDuQa2/Lk3doioV+LwoGo6XkdERJdrZNHXZ
	 UEUCtFmruRXj4x2skFdRGpVPO26QAdJkLzRrNCaha5V6LJ/iHWJ+xA0G4ri0v3xESV
	 VPGtzue7Kg41Gp5Rsorpl71sI9ERcD/eI2nJSFlfsQVdgu1mLg144Z1WEAxDHgurvF
	 38oxwEzlGnxKg==
From: Lorenzo Stoakes <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@bacik.io>, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
Subject: Re: [PATCH v2 0/4] mm: yet further AI fixes
Message-Id: <179813176358.757838.16146312744633934583.b4-ty@kernel.org>
Date: Thu, 24 Dec 2026 17:02:43 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: sn5ugzqwud6tdn4n6xqzbg351k3f5k11
X-Rspamd-Queue-Id: 724204000F
X-HE-Tag: 1798131770-606129
X-HE-Meta: U2FsdGVkX197g7QycGbGztUcir4aCP0mpI2OBCxp5jdx9AMFIcUHnBSQUwaC8esrt4UT1BLFewDGncpbcHZGCmPVCq6X38/scBsDiX414XWcS2rujzgQVmYcDcunYUtC/RNbc/bE6G5KcStb/V16CUqFaCNa5Sf+TPT9aaFk2Ei8rolwaxTUxH1Tfm/Unl1QkDbU79aYR+2+7nwVryEE/Ge0brVn6TQ8NBQyG9SAGQosLR64MCkc7eHTj24VL2zE6puPPVgLNovj0scw+3qRVmKf5rtCnaOqpf67Wmq2V4e54bZadhl7EJLQtmxPmdAHmYDWufOCyy+TDEMQs4zMuLqj5W2xTbC2TkJLYdZpDPET8A9AP9g//M68HNOs2yGMvb1Dk745tNHVsvYoVMB6/TP1OCCFVUYRbV9tJ5iF8oTDaVPdYjOOE+ZuhGbMcDkhGvwq9ug4X+94s7G1dPXCZuUHr6fNKMxUKREFCf0wdb5Odz0QRsNQjP7GDsVD0YaI0UtNdZhZ4h+KAmsXVNdGEGpjnfha91kfE1vrXZsaoSGs3J2pfbUNJQooTgk1aP9HIygSPm1td6sx9pJg6MZnZUQygjBAAqOH2/xw4RbV4eEYvc5+Y3ZxZXyDU+tuwkUND8EZLfcOvXkc3GaJTUPL440xQuSQLeHQiN+lxNHJAnFDeA9994dwztyKf+PuMJJPMsgyZdtPdNFvTKGldCm6Tdx0fmOuGS5H+Awm4UnCldtrprfVV/8n9um3FHgaYp/GdFWsSYdnn0bmsrQMESdcutzC7Y27IZdlhalCavlQKE9svwQ8EKaiClkx3Jwmvkqe+p1jlXCF3jj/xAJQgTJQszHnX3H95zvWR4mrLj6jiY0I7vJ9ICNYv5re9UIY7wL6A7cq5Q/r61h7C0jmqzXrf8+RPozqMo28qq808BaIHjUDxXsdorPzOj9E7OsbNlwKwx4AITNNI5SZEHv9wLk
 JTgh4KNH
 9eWSWdtsmWKdyhkD8R/IpO2hPfrdGz+GoBoETV4v9otYEEXSnsaMIqz0QOcjJ+PuOyEh2bFHcJom34SBETGF27FaCtqRlG6L7PkawYMAFjIIpGVZJOkS3Boeci+Jpts2Rd4DHvdjoXsztXHim+9duF/3ZsG3zZtfYGJrxcdtC1CgtMnkJQ3xc+0MsEUxRxkNvfhvGJo6t3A9pJ4bowEXIUaNzGpXWfBZTNE93qcVE/W9gkEDElJB+//oK8w6P1M85/rprsTAAbKhqP5AcBfy7uX5FXzZpj9F8bbjwAGW1q6xE+yZZTXXtbvpPi8gtg9XQTMIBjlZdJOK93UcFL3PKoMtO9+NfHsIUJp6APuVbe/jRHdzx8kTBrjB2Y60sFKczTWatEIAPYBr8wS2D9mGYYwdQ6bMb7lTH5qbncqn0GTn93kJBjg31nn9cmxhvaaKLCMOBLahfXzwhQRt8uQUYDtynat2QnVTPBDz11lTms9n4zVAZCPTii3d96w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 17:52:02 +0000, Lorenzo Stoakes (ARM) wrote:
> The usual deal - some more fixes found by our algorithmic overlords,
> filtered and beat into shape for your viewing pleasure.
> 
> I filtered 11 patches down to 4 (!), and we're left with:
> 
> * mlock (~medium priority) - per-CPU mlock batching could race in such
>   a way that folios are left mlock()'d even after being munlock()'d.
> 
> [...]

Applied to mm/vma.git (for-next-fixes), thanks!

[1/4] mm/mlock: cap mlock_count at 1 for batched mlocks
      https://git.kernel.org/mm/vma/c/805e6804ba46
[2/4] mm/mlock: don't mlock ZONE_DEVICE folios
      https://git.kernel.org/mm/vma/c/19c8ccfeb3c6
[3/4] mm/madvise: don't hold zapped pages over a uffd wait
      https://git.kernel.org/mm/vma/c/520fb6978753
[4/4] mm/madvise: stop MADV_GUARD_INSTALL on a fatal signal
      https://git.kernel.org/mm/vma/c/daee94ec8ad5

Cheers,
--
Lorenzo Stoakes (ARM) <ljs@kernel.org>


