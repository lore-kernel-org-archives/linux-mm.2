Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90A4D606A334
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ufH4+iJy
Received: by kanga.kvack.org (Postfix)
	id 703066B05B0; Fri, 11 Dec 2026 09:58:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B3446B05B1; Fri, 11 Dec 2026 09:58:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A15F6B05B9; Fri, 11 Dec 2026 09:58:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2D4696B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:58:20 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B429B140A4B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:58:19 +0000 (UTC)
X-FDA: 85532007918.24.5A57170
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id BF3591C0003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:58:17 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=ufH4+iJy;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org;
	spf=pass (imf21.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797001098;
	b=k8JyyQd1Sug6gPJzUiJnSIOyPqzFEd8EjATj2vvXzqo8w1zrb0E/ylD0zxPZh0K07G6YmI
	U39AV1FixaKNUlhCPBYy81sUnE8lPUfwCvjHu2Y44K/LG4waNHSHiaPK7XvZ/IJMZiW0jj
	ewjoXwYTS/dREkQ16KeMkkfRQrNDhUU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797001098;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7/iWzIZKsGsvgNqLB2MXOumMSycJ0jmftyqe/cVMfXY=;
	b=1p42MrYsnsfYkYdPzAA8+vl1KpQZ8GQzNk8htsEXQbJQ+13lFgMCueafDIHv5Ei3wVKKtB
	oK9cucb3D+l7pS0mGUscpZXTQORYgS24qkaXrHbYX8b26hbVYQmxJmc/x5Ossn0TGUGlpB
	cu6e7ub8g3NiOQhZTzbHm8zO8Oftw0g=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=ufH4+iJy;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org;
	spf=pass (imf21.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9B644439FA;
	Fri, 11 Dec 2026 14:58:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E0B81F0156C;
	Fri, 11 Dec 2026 14:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797001096;
	bh=7/iWzIZKsGsvgNqLB2MXOumMSycJ0jmftyqe/cVMfXY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ufH4+iJyITivGwSBJfMTQxjc/Ci03xHYdrRFj5oWL7v4G4sxnV6YVhDVwHbSKzNM1
	 CIIhRh2i4vhsjS2Ke00Vbe+89E3gYC8VJcFfWC1XMB6Tobr7rg26sbCe4oBlm0aI82
	 YWhIneUS87n58J20G6xk1M2qvpcIYlR+EDLRjMD0=
Date: Fri, 11 Dec 2026 15:58:13 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Lyude Paul <lyude@redhat.com>,
	Christian Brauner <brauner@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Dave Ertman <david.m.ertman@intel.com>,
	Leon Romanovsky <leon@kernel.org>, Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <sergeh@kernel.org>, David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Igor Korotin <igor.korotin@linux.dev>,
	Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	Ira Weiny <iweiny@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
	Johan Hovold <johan@kernel.org>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Dave Jiang <dave.jiang@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	Saeed Mahameed <saeedm@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	driver-core@lists.linux.dev, linux-block@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-fsdevel@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	linux-serial@vger.kernel.org, Oliver Mangold <oliver.mangold@pm.me>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>
Subject: Re: [PATCH v23 4/5] rust: rename `AlwaysRefCounted` to `RefCounted`
Message-ID: <2026121106-outpour-ominous-af22@gregkh>
References: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
 <20261209-unique-ref-v23-4-e0aaf7edc1b5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-unique-ref-v23-4-e0aaf7edc1b5@kernel.org>
X-Stat-Signature: wsyxp3af3pnci14p6ae3t6ej619z61gi
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: BF3591C0003
X-Rspamd-Server: rspam07
X-HE-Tag: 1797001097-95440
X-HE-Meta: U2FsdGVkX1/GP/IvoV4CAi1rB7abiXHpm20RgnbAo/E8oTCRmyn5lZR3RS2Zb0OA/8NmIZ5XG2QDj8q6or824tEoJbAT8HyNtKPF4gnOTb3Qc05HIa9Q2WaIRvDOGhnzaXRfTd1HpbPmy8C3yAzYGRSy1d72VXKq6mjO41lokDEhuGBr24odEOqFIYZ2TrH+vaPDiM5GJqYkJ5oybwreT6NplPM1dumKTmSUHVxoF6RPiiY5s5x93XRqTaiMYZRYSnqTuJuAJcU7R4uexKn6RkzWPBxISinJNR2Jns1lnWQy1Oe6hK01oa/SiGAO1tX6WSAWHasMCFEOx2sCy7TZTtOMOg+RbM2rzK7IlLHDn8R7HdNh3HVSiUoe7+O0U5uFPtVToKGM6mXx5VhUVtNnwiYtgpDbwFR5udFtDBSBLr49rU+/g7Ueoug75wVQx8zD3DcqLTaPqn44M7iKGSSjLWzcvzgl8WwXBR6sn1v+CXN0EYifKS5YWU66/k/tusK02Y+KetxXZkRX+qrNNiuBFc0LtmEWHccm4+bVP6/sl8AUEdzhRPjAxRkdoP/AGTkxjUGT0rMltMz73351GIMSOihcKMPIXvgX7PuLgX6M17eDvK65Kh30N+yoipMAP0Ldv/l8AhxM6u8IOoICfDsdRYGQ1h6tIsxjDouZ3jnVMymH6CK2qGtyPxNrctdwVT6tFUNySdJJFfKFl4xp3QyYhjrOf3vpQJGuUhI6GyRmgNZc6m906a5lErBCHidT6/rV1gRzXgMnu0EDRBNumf8D1Z0s+noY9/p344dlzEtYaVjEGxLmGdsfq+wYJUyktlW7G8YGH9m+DpFWpaQN77BLAwYab4fVazohWO0U6TiW7Ct2leRPCsgq9zo+20/tqKp+oblfNxKMLk01I1rrlSC8kGuzQeByh+pM0qyLbUt+pWTepgAXo60hqgOM9Ig8/TcwH1NZaSca+xGt6u4xul2
 2iE83Mt9
 JTP5qsT2DwZRXVv2bOwTJI1RCe6GxyLzq51pJkAlUglg+lXRERBTM2WuloII0nTUOOwuxfFE5sBuMfp/w8xMkxlHNKC7ivmcvvZcyKbk7ukmuv/JqGyEZHigxpUk4c+fGJ7rkufVtOlJeshcoKjWcqohUYQH4D/e5+DyAfElG2k2LuLxC+twpWtXdchZV2KXEwJScswA5WG7VJsfC8McKdVFi9warfOCqKsdv04Q/0+WPiB9Jh97soXvRjRtH9lhVSVFjO0jmKkFu2keonffWL4n+z7nHHwf44or3i7B+7yZd9iDFMObN0G+6977o6sPtQzec5z3IsDX8lrFoVZ0eETvxPMgpE+NiWaz0qzD4yXJi87z0boIE4Rfungh5OcBxCd+P1r8clPlf6h9PhUBd6kR05uHVCf2pon5n9lweaHE4QoAkv8yRCmSrrhqi9r18JeM4Q8Or3qtLjWlL1eOaM7ugSsxKfuseUk7VwniJlQge35rITdbRxCqaZpuRSSg7Phq/EE7GrJgt34qqNmND1nGnHYaphJALM0EID9S9m3Wb+gl4X7jRYmJUOSKX084KiJQk7DQqD/t8uIYVM3yw4L8nD6c6xVFBiI6WnXE/BaYuoerDNGOpVBE1JTyTwGoE1xbgmn76Sst8br2OxOcpNHS3U38ixVq1sECNGD629PUDJ9q4Qcfslh6341GBsWfWzbPro5HH6EQTNFGywfVGDay88NN2DnWRCAPd/zCWN2BUMwRT4j4U/6pRKAf7weABSBg2B6FPoStGZ//jPVRRj31LcFWDSaXUNhpLob42K8CwnJA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 04:30:00PM +0100, Andreas Hindborg wrote:
> From: Oliver Mangold <oliver.mangold@pm.me>
> 
> There are types whose objects may be reference counted in some cases and
> owned in others. For such types, obtaining an `ARef<T>` from a `&T` may
> be unsound, as it allows creation of an `ARef<T>` from a `&Owned<T>`.
> 
> Therefore, split `AlwaysRefCounted` into `RefCounted` (which `ARef<T>`
> would require) and a marker trait to indicate that the `&T` -> `ARef<T>`
> conversion is sound for the type. A type that implements `Ownable` may
> only implement the marker trait if it allows an `ARef<T>` to exist
> together with an `Owned<T>`.
> 
> - Rename `AlwaysRefCounted` to `RefCounted`.
> - Add a new unsafe trait `AlwaysRefCounted`.
> - Implement the new trait `AlwaysRefCounted` for the newly renamed
>   `RefCounted` implementations. This leaves functionality of existing
>   implementers of `AlwaysRefCounted` intact.
> 
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Signed-off-by: Oliver Mangold <oliver.mangold@pm.me>
> [ Andreas: Updated commit message, rebased on v7.4-rc2, converted new
>   implementers, relaxed the `ForeignOwnable` bound for `ARef<T>`, updated
>   safety comments. ]
> Acked-by: Igor Korotin <igor.korotin.linux@gmail.com>
> Acked-by: Danilo Krummrich <dakr@kernel.org>
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> Acked-by: Uwe Kleine-König <ukleinek@kernel.org> # for pwm.rs
> Acked-by: Christian Brauner <brauner@kernel.org> # fs, pid_namespace
> Acked-by: Markus Probst <markus.probst@posteo.de> # serdev
> Co-developed-by: Andreas Hindborg <a.hindborg@kernel.org>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>


Acked-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

