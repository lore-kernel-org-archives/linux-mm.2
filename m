Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 334BC606A334
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epNQJckj
Received: by kanga.kvack.org (Postfix)
	id 48B2D6B00EF; Thu, 17 Dec 2026 05:19:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43B8E6B05B1; Thu, 17 Dec 2026 05:19:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 352846B05B2; Thu, 17 Dec 2026 05:19:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CB97C6B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:19:41 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5E4681A0294
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:41 +0000 (UTC)
X-FDA: 85553078562.17.4662899
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id B6C9FA0019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:39 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=epNQJckj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502779;
	b=2ADvhuCQ5YN4ZseVpjWThO1G4igxuQloiMAACdNFMeCzKE9SsxOcTaNQHD1DsoRXzUwK0W
	9SCR5+Fkz4jtZzNVZcs3FJ02oaozwHEO4jLtBPppuSJWmJoRWg4iYjdTjiEGjTHC3Qwku/
	/zfU6XgRFLeRJsN++75qDRiO3XTJ5GA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502779;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6Y7oHWM2fJcHVgIa5v3yEFRqRtqBXeNMzILo55XvqVA=;
	b=T49ZGpgn4S8vefi2lZsT+OWIllBRngUMNQG5SqqTH/9LxK1ZY43/kV6g/B/779VQuFX1X1
	rCyCu6mNjo1+iL+6TeenAUlccnPeXrQY9IA0LUOTDmuGF7LCY9e6Hc45gJm77DokWrq/dl
	sKY1C68f1QYaCkF9FOIiCl2axRFwv1U=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=epNQJckj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 44D4C60619;
	Thu, 17 Dec 2026 10:19:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA3C1F00936;
	Thu, 17 Dec 2026 10:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502779;
	bh=6Y7oHWM2fJcHVgIa5v3yEFRqRtqBXeNMzILo55XvqVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=epNQJckjMJY73MGkSCEnrzE8bbKQ4c0+ntI46e5TySdwF55TyD1o/r8yB2s0/aJiZ
	 g0y09a1aRCJr5Of87SrnQgi6S30Ss51rq3fo3cv7HvEKQtXFpCahpr/QbksysMpzEe
	 IJMg+Dy23nmEX8Bqjeaaifd6amculVN3frA5SOF656BIiBnYr7QWlDcfc/8q5Is7tS
	 djBM+mObclqGkYEym1Ddj/FFv9ynDZn/8C/GVDIfb3NV9HIRgst6Ht+7FNvO4VEG2l
	 66uty4h/XdatE9rPWUIaYa/zWWd8u8y3CZE+eAhOKUlBubZYUc22QfWxix1EqAtVOF
	 6PUSwZ4zej28w==
Message-ID: <sashiko-outbox-274973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/40] nitro_enclaves: Allow the CPU pool to span
 NUMA nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <a9e41994a4e2ea6dc662c31f36bf72236b084723.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <a9e41994a4e2ea6dc662c31f36bf72236b084723.1797067767.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:19:37 +0000
X-Rspamd-Queue-Id: B6C9FA0019
X-Stat-Signature: shd3w6mfw7g8n1nknxba7t6osuiefscr
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797502779-782739
X-HE-Meta: U2FsdGVkX1+Ml0YYqUW+N0fP/YGIMyPEHNZc39ytAPElYnJo0inxAgGlBAdETUT+BJjH/W1GkPwHi5cZJkkVHmiQfxCehshcOZrjC35Ieh7ELXEB/V51IWzE69gOgFm9zqeqho3YrGZREXXkJ77FwBn34oRs2GjYf5zblst+iC6B9j78Ontu66nCYRxt7q2MKNsIy7w03D4I/TjnkvI5gN4mggD+gHUYp6QMnOIw5629Ho3urakcNiWhI/hrLa8JsMcri5wZYAiTIWjai+Ab1hbBXVURpdePLe56xYRdUCcrA1I/Ik4b+Dq0yDKLaUEhBCxV9R0gaq1g6fX+KRdGi65LrEGpZ+seArjncX6zwDW8WwQHcv4S7g+Kw6bOUQ9MyyAeaehGhnmnxjdtEsxsfwoB8vPT1gofY/v9dLKWp4+ehFblVE6qdJzsWij8B8ZARUjBHCNr3IeJ3jC21g6Utyap3oW/ZkNxkmjSrH01sCMfMKdd/OMrKy1YOS8lzAkrBzqIvMdjJVetHprq/1tIgjjr6oHZCAZcBvTwddtES740lQzeDheg5csJdrZS7rwQo6vlvqVMdbPNoCzXJPaD2gtaLDWjNbIJQOzMOKQJhihfxqTs//aQS6ZLTuq/HaX2miJ1ghb9/YicMo7COzmYH8IcwwRHQiMRgeAu2N1pq37kBMt41Ve+YOa/DIw8kY567xzKwKHCOuHQDdreRBfXgbaCEEDqoLJtIwBQsC+D/VFzSDE0E3Fl7EGL/vlsuv2JtvLHjrZYbbXO153SKxqkWXH/VujfPJUeTjdxHtwVPXT4hSEVh6wBEyBkrodCv/gGosxJ9IoiTjDIJatRxKucDlJ+8q2NF5o0N+m5u1Dz9R+XsYbiFDd5QpxYDUJOLqFpyksMvPYjslXQyaK8ZuYbmBrsr6c+qF7HnX2sFouLENHvFRZ1qBhpmxHZL2Vd/qny80FEiBqApIWToWNYHFj
 YkWk23ed
 vTbMFlTrQDA2/IPS0cRHuXHYMLVclxgcIwQr9GVht6hPtoQVVVoYd43uWUOHamEZBQwrMzUL1NSmqZKW2AU7wt7ZpreuUecNb8NCa2lTrkLZG8ObOFu8alzmw7kX4P1hM4xZFk4DGTfTCbQD3tezsQCW8y82ioGRyd2aeGd/e3lJu7rAS/F+SJtiwfDGiGt/OwmHxtT36OD6mccmZOth8TOmLzylPhjb1+uIhnPxjtTLt26VeaAgp3ms+7H7yhSUA7iiggrfV24IXKE1YiRdB6TuUDxprL8+GN1GB9bHb1eVVSoR5dVjPKiAx93UMKNX13ZCAAooOkx9L2qrFrtSXp5KTPpp2PQnaT/G6bc2oJD7nDgNiGmzsRyEhTqbRIUpOlC8ZTE6OjC3/dd9zanyEY/E5rRVHu5e06xqgGpJJuDqZsjBKrEXxrN+0+3s6V4dW3GzUGdEzZbN59gD9f3Xc8/f3gLOgnH/lryOb0NYx5W5BSV/VaJ+YePvDz2PYwGUDuKI4msOQMJ/Wc/LPIcQrbZ+msmRe67cIQHeJ+x7yOAgbTZF0sbEMWzFC/U2b4E5ufrOnMf97i3db0+IHjZD+3ma4BYn6PHsuN8XyqMb1XaqniBGpM+lHXQukg2MRoSxtXaNU8PEm9wA6xKsbnMRleEFjyYxTyuyc+vLitZMDXZ6FLQSqaVrhtN5T5JpMwYzDhKXeCPGMfpu96mJFrGo45X4Gc3FGZmILW3SA1x/v2nSbH+3QFk97CU3FiASwnSDM4rU4TXegK7j+Lg3HePb7WKZA7Q9SQ0kac7ieSRQWeZH7/tAViWEnYaW6U8ZB24GvfmqV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nitro_enclaves: ne_cpu_pool static init omits .numa_node =3D
  NUMA_NO_NODE
--

commit e6033ad4d21f5c2f32f2ee089997e6b706507180
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Allow the CPU pool to span NUMA nodes

This commit allows the Nitro Enclaves CPU pool to span multiple NUMA
nodes, recording each core slot's NUMA node and setting
ne_cpu_pool.numa_node to NUMA_NO_NODE when the pool spans nodes.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 574439ef67de7..18521e68493bb 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -128,13 +129,27 @@ static const struct kernel_param *ne_cpus_kp;
>   *				from the pool rather than derived from a thread
>   *				count, so a machine whose cores do not all have
>   *				the same number of threads is sized correctly.
> - * @numa_node:			NUMA node of the CPUs in the pool.
> + * @numa_node:			NUMA node of the CPUs in the pool, or
> + *				NUMA_NO_NODE if the pool spans multiple nodes or
> + *				no pool is set up.
> + * @core_nid:			The NUMA node of each core slot, indexed the
> + *				same way as @avail_threads_per_core. Every slot
> + *				holds a core, so every entry names a node. A slot
> + *				keeps its node after its core is handed to an
> + *				enclave, because ne_get_cpu_from_cpu_pool()
> + *				still reads it when it reuses a sibling of that
> + *				core. Read while
> + *				the pool CPUs are still online, before
> + *				ne_setup_cpu_pool() offlines them, because
> + *				cpu_to_node() is not documented to answer for an
> + *				offline CPU.
>   */
>  struct ne_cpu_pool {
>  	cpumask_var_t	*avail_threads_per_core;
>  	struct mutex	mutex;
>  	unsigned int	nr_parent_vm_cores;
>  	int		numa_node;
> +	int		*core_nid;
>  };
> =20
>  static struct ne_cpu_pool ne_cpu_pool =3D {

[Severity: Low]
Should ne_cpu_pool also initialize .numa_node =3D NUMA_NO_NODE?

The static initializer only sets .mutex, leaving numa_node implicitly 0
(a valid NUMA node) from module load until the first pool setup or
detach.  That disagrees with the updated @numa_node comment above and
with ne_detach_cpu_pool(), which resets it to NUMA_NO_NODE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D1

