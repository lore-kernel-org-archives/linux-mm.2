Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F730606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 23:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfPHjWfM
Received: by kanga.kvack.org (Postfix)
	id 556456B09B1; Thu, 10 Dec 2026 18:02:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5064E6B09B3; Thu, 10 Dec 2026 18:02:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F5836B09B4; Thu, 10 Dec 2026 18:02:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 17C5F6B09B1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:02:35 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8D7A61C427B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:02:34 +0000 (UTC)
X-FDA: 85529599428.26.EFC2738
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id E096CA0019
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:02:32 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BfPHjWfM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796943753;
	b=2UOuKTg73pPSKk8ht0RLXg77vxtMXRkzMczVa1bTL323fzmc1zSo0pbCTUjRuJ3T0c8vJd
	dNdJytHYlt8PkBI7SYTEzJe5L51M1B6dFiXNLyO20NQQmQj3r5wTAfaVOMyf1lSRXGkKIS
	PjseUGH0q6KV+9WC0nZCPJnalDpfUYU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796943753;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7la5aPqkVTfSlwyLRN4hwq5lmgqDdZ7Ug6hdsMql7zI=;
	b=Xpb+9dBovn4sISat0ro9q9rbbABLd8+Ts0QPOV1zsTXgv+8r0Vp8WJkI7XovvVRcQ9ymcz
	TCoiQvVQAQRvnLp/hUBzcLfvbAbJe1WpKYm/S/zO9EnpR4L9x5VbDZ6afxXgUhgen1sDoj
	heBIxxNaLNdUzy2Oh7tjnv/pBxkr4uw=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BfPHjWfM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 27B0841142;
	Thu, 10 Dec 2026 23:02:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 019051F0092B;
	Thu, 10 Dec 2026 23:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943752;
	bh=7la5aPqkVTfSlwyLRN4hwq5lmgqDdZ7Ug6hdsMql7zI=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=BfPHjWfMei6BYCFiRuyOlB7Jnd4zM9vv+57SB1T/Do/yvhBqaWOPFOdOBghMHW7Su
	 L/uouNavWORq4to9MXP16UjnZdOCSuD8uLu2zoYdw+kTEIP7RdPJnTOW75SpTh9Nvs
	 S0mtpnih0RrB1sNpT+ERoFylL5ba3RvpD+VI1mBSjUvdqZOqHNbD0VwIVmFuPzLi/j
	 MvhguMeNAWuYXcRtpuMq5cv965k9Y6mTRIimg5aLsu7No9b5QeQUkfblZ/b2/igkzz
	 h6Zq4+iCZomXr7xKf6nXxPUjcc8JGah2zetCQyiirGWCUZNi/c0Y9KmkF65/1ikOOX
	 qv1MmCxo6L5BA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 00:02:22 +0100
Message-Id: <DNHFE764OVOO.31YXSGBITQ0OO@kernel.org>
Subject: Re: [PATCH v6 4/7] rust: pci: add a conversion from
 pci_ers_result_t to ErsResult
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>
To: "Simon Song" <xinmengs@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
 <20261210154611.2648364-5-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-5-xinmengs@nvidia.com>
X-Stat-Signature: b8jzdabdbidbgnipd8xkd4ewpfcaznye
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E096CA0019
X-HE-Tag: 1796943752-22102
X-HE-Meta: U2FsdGVkX19GcA7qKqN9ZgJgfPLterxx7HxPLFrMD4fBPrx0gH3/PCW3w24VzDEw7crYqoI6PohhItZqfoq971bZJPMNtLYbRUgIwT6uSbmiaqfVUWeS2v7qqAKJaoDhCkMW79bV7FHSydVjmoiB5ff85tM8iBWCsvb3kEyhrmO4VQh+D9uYrGkwgmXyZfn52SqfuyBiD+SJv9O7N1+tV7kAunwMwk9xkjhbfDt+tQZXmYdKPzFDvF0hsofXouHW4mCMXcqC8PqI/hfzGbP0flb6+vE1haU4MWN190p0ODn94izTPQfNRPyd9rAjEPc5UcHsQc9ZTgkI6/rPxT7Sfv+0eHDLmH7z+TB2oVTosgTjnOa4uAwTZBM8RSO8CWNk7EBn0LyAf/3HkvfzN9cbUQc3mWylhSEEETV0JhmuVihWhHySnW1B9vPzSMlyNHXpHVTay6azL2yP0kB5znwNJrHUGaxvf3kwyMhhWZingwvfp4ExY16jeEireInNEWadvHCsHCh7pD8JlJ7K6iTN5OMK4tyVjHZirlIOuFBbZB0xn4M6XntLmAqew4BZYJpN5qIUSmzX4oEHoDYbBixh4WoeXqNdfoS5bwwWbpHRynB1+hNpvIGJva+C1/4r53CAhv2/xOTUivgVN1x7oqnuZe3ek2788P8uRp+2k1NtDw3DC39W1d83x6c7gCRMrUP7wtipeB52LaT9BE6P97gA8/Z7n17mU1qo4uSro/YHTpS2anDqZ+MWKQ7Kycf0HNcXUp4tCPAKMslokoXj8NCKUDcVPulJUWfG+9WaasUV8OgFPJtOMbd1YW78OakU42B/2in3R5AwBSJHtupMa2RzIdmmw6bujVjFoHoS5HYrckBRV8XdGWwDPOhEgnGxCCwpPNbTWZbBxlqduiff6cZDASYZ+hda7a6fcaamBTihVjpYOPcEBmeIsX3wKaFRAe5TFkQq76qqJ69XVjZhS1K
 3sqTYJCy
 x7UUjLnol0hdWfE02KL5i/EqUN5bRbF9+/RCbC3wTqrTHrwTyoq2m011SoIl3KXWMwKGm1BYLUxQewSgY6mjELhDLoCwL8/hjWPi4uxeNyAlrzTZ0UlECswbAxJPSqigyGCun7RDJHvEqpevYwUHJL6bTBScZEOoCShQjwobmXyg21IkauZscV7wbgixjWUp8Fjekerf7tZDZeMfoFQftfEmVSLF7KfsYJbvf09Ub9IeFxFWikSMHZOJtuNurFyI6vHnsIxp4hqO4GfNM84JxxifTjEdHO7kCdZnx0AQHB0WZPcvI8oeuC/i3v0cjSqk/KFRT2RbPuasu5hxqTep8TgGf6WaXiuUps3p2shG4lw8nh/OtXi9Y8zFlEwjkmfIaU3wktk3CDKzVchThINodR1a6c1V6g3+TfIBsFjirOLkGplcxtfjEv+9vmQS89VpwPjxjKbIZ2SSfQwMi/xf3+qx1ug0tkv4mlQWzVGzPGuI5WcNQjW1MuhTgGhIXdp39atZL6XnjmbwJNqS1bpWjyot1i1VNeS0XchU/QzZaKkTo50aqSuM48xqwNPFaycUtfxzmpFbVu1Z0f5SjsoF6qEddER79hQg1Zhr7+JT4jxhjZi4m2Zl44f6Tpi+yGWx2ECuP2/+RRbEZLioVWBwWfCiVDkneZAxfovPf5Rbs/+yOxZQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 4:46 PM CET, Simon Song wrote:
> The error handler of the VFIO PCI core returns a pci_ers_result_t, which
> the Rust VFIO PCI abstraction has to convert to an ErsResult when a
> variant driver forwards its error_detected() callback to that handler.
>
> Add ErsResult::from_raw(), which returns None for a value that ErsResult
> does not represent.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Acked-by: Danilo Krummrich <dakr@kernel.org>

