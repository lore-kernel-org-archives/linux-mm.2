Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BCD1606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+LpQRPM
Received: by kanga.kvack.org (Postfix)
	id 5C4D66B05C6; Thu, 17 Dec 2026 05:20:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5755E6B05C7; Thu, 17 Dec 2026 05:20:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41CCD6B05C8; Thu, 17 Dec 2026 05:20:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0C4F36B05C6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:20:11 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 987371C2C48
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:10 +0000 (UTC)
X-FDA: 85553079780.30.1F56403
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id DF43EC0019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:08 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N+LpQRPM;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502809;
	b=0ANCOzAmub2gEc5d+mAgrO26aDmQag8+/SH2oQ5lzIDXmLL4wMmgVHcQqvCP4QGvmnjAUL
	9NBq5DzeOzPYQL52IXHfeX/vHiYlQ+ydEexVLh9x0RyPfZ3rBwhjgTDjmOZr5UKIjikpHn
	u9i/6Cx1Dms7uRlG8vud6lHf4Ba1sPM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502809;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7ME4BUA58IiRVZyqX3BBOdLlEJp72UNqAIJraaKRFng=;
	b=SFoOK5u9zWT0Qr16zrdq0gfmNGXF8hOHvXlQXOAcE4L/OpWDTJecjLQrQTwSJUu99t6ZHH
	3rZvUMyIBFY1I8hMku6Lgu4tKR3R26MeF+GqLTP73Vatn959KDfRMmvLGCYNZxCt3w3Tbv
	9W1FWr74VkeAjozQd1mQ6CX/1ITZ0Wo=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N+LpQRPM;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 805DC60619;
	Thu, 17 Dec 2026 10:20:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95C71F01564;
	Thu, 17 Dec 2026 10:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502808;
	bh=7ME4BUA58IiRVZyqX3BBOdLlEJp72UNqAIJraaKRFng=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N+LpQRPMovTx8VB2GAECrubport9PTSwKJ4/mVFnZ8og4rAWgy6EceXD+FuaANdaS
	 SWzF8bu57dsXOaD/RtCf/BQiu3VvB7/t5qJ34+tKqPBm6/biLtpgmTiC+EpvDmt5yX
	 KTPnxYb6gv7q8LkAxMBRWTJ84RnOKL3NZX9fR00Q7hh2CY3vtS43JpvYuz4lpQkS1T
	 c1e8rwzd8Nga64KAOhq9TbYf+PtO4BGPjRqB1mSqNVFSqP0YumyVoLlcbYJmhnNz+M
	 Mis+AG4eABgcFIXYFUNj1jFFAsM871Ki5BAjs9YByq8VF9TeXPo5NIPsFzChjcVjS/
	 vQrp3No+uO4RQ==
Message-ID: <sashiko-outbox-275000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 28/40] nitro_enclaves: Add NE_SET_NOTIFY_EVENTFD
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
In-Reply-To: <c982b19cc2eac242d9c47e1c4db0ba8dfa4c5dbb.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <c982b19cc2eac242d9c47e1c4db0ba8dfa4c5dbb.1797067768.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:20:05 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: DF43EC0019
X-Stat-Signature: ybpynqbrmkogax4ap89xo8po69kuoo5s
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797502808-302456
X-HE-Meta: U2FsdGVkX19WCa95cGoRRSXWa+m47b2pee4rEZ+87RhBifcPQhWP8itRH2e5obWloovBG1Xk4WM4qqzTI4qwGvWvZkFm68NoD3ed3Ty/Kf6anu9CBcAK/fMd8iSf2MPDcurYb2YC1Aw9tE9fVZPvBQUusvL+JFfdcnleyqRMRmJBl6RdfLcIkLnec//AuuZh/Iji+lZ6JGZBTq+KtLFpLS8BeF27HhXmDJ3nE+m3GX/R1UFJlC3aAXQ2CPZmPMNJbGO5md+DYceMTSpU+hN8r9Kfp5qrRq3mtUztG3KMFeevT78ZAyMCHHujsMnS1Zu1eVZC3TxgO2uw8Zt7Jw4er3wpbyHg0acovU1OQj13GKyYszWj17I2eLJDJ7EfaV+xQCYTXNEa5eQkaBVwZ4DD7lQqyD35Nk80m2QE4z0tHU1LjTM315ybcEzsjT4SABwE/kEVN6AhXqb8mB0EWJL8SiNKSfptVMN6GQ9tGj+MvJkHQk5TawuNaITAGZayEJAcluO9+Gr4o3HJUj7YvGGSE1Y72iY3w2QpKpZ1ecKEU6lUHVDQQRi4Nxz8WNxWT8oqh5Ty0IvCA5aapVcAizU4sMDI+OpmX5EwsQNaBUJb+h2SLgiK2XKiedmk5bWtRbEERnb/uhCoO0vCFmWbNdAioNZ0eCBJT0pRPkYbv/rM7R0hldUOnWb4hCf3czIWpsOi4P97dBlxMORKykGQshKcwg55xMWEoTzdKOifW7OGDMVOetDij1ucTmOZKWH8zhWyxvOzGaK/hIHm57S7GDa20yykEM8CbsP+Vk7Q47MhE67O/kQopcG/tk4pcXyQc3XTTrrwX+PqcvGDNwLGpMrk/KoDiCR2fPknX/pwU80gvBy7d3HGlGRauz2PeRB0y5wod3Wns6yPDd5xTVJNDWo8YHsFvH4NySbm6N6ZzxebKsUPlC2xk6gAzqAw7Kl/23wXk3QPAhol3kTDzqiwkc6
 lF/GhXs9
 w6iOqcFtW+ur6RtPbcR3UcBQtZS4mUQpXoySWsVUpmCB+yM0d4zLVULpzMZxlh+1QEvp7xCcD9F/XvgP6LfIYb9PpVKgj1hKewHHbioQXblObcSXCGm+5G9EaUZ39it9wsi2xJ9DEcHSyUOoc1cMWNWlzqzxpizUJH1VussPkjUv3q7qrCPe6/kl2ktHwRohH8kvLfCdMFfbXYzCNJQnYB/tSC9Lh2rmkJw3/D2kvoLzbZek7Ug3Rf/rsAmmxYfuiQDfw8G87XH+jH6PAAA8D872Ev6elMA4nj8n9FHETCE2vKlqngtaydDC83xplkvi32yJAmerI9U9bdDhVFWHABl+ToILX6+rKoqjuKWbgFPrmwIw1J1haotdhGwmcp8YCjS9ULMgtuR/uKA7Kdp3wggc9tYDG7XzPlxzMZOSmBRs74lk3fjDVHaVt5vlZQv3O77gYbsQiiAs5Rk2zf1m1hdMw+CKz7jKML/D4SSBFn7Zm+Nux/A6x1LyYVyq5QM3OWRIhjbY0APFOKsYSy26f58/Rm56U3TEOK/dncq6g03vdXV0qn4Dgozlz8gVLQfaryGfBJ9byAIMrjOx4D1P70BBHF+49oAaN6prg3GbgIzBEKfLoXL4mhtywupAPhZiaP9RGLmwPR7kI06Drp+1Py89JSv+1sk4SMWweQfcuJ+sqmVyNY37kE21u52jvHOGzmsHvk4ATNe4c7CzWQ9L6IyfasQcZKGF+9bxJYLqRq7VzOZqqAv0qqjsmMIzMNBqWkVXUxQlfQKd74ZbWeTXd+zGfJKRsLfE+2zcwaupfdyae8r9ZDnxU5h0H3sr84HoX4IUb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nitro_enclaves: ne_enclave_free_slot() leaves unbound mux
  bitmap bits set
- [Medium] nitro_enclaves: synchronize_rcu() stalls under mutexes on
  unbind and teardown
--

commit b120fda0bd9ead576e559dfdd675337cd432b34e
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_SET_NOTIFY_EVENTFD

This commit adds the NE_SET_NOTIFY_EVENTFD ioctl on the enclave fd to bind,
rebind, or unbind an eventfd for an enclave virtqueue's notify index, and
updates the interrupt multiplexer scan and slot teardown paths accordingly.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index e4e74008da52c..5281b9d3ae2ca 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -1909,6 +1912,357 @@ static int ne_start_enclave_ioctl(struct ne_encla=
ve *ne_enclave,

[ ... ]

> +static int ne_del_notify_eventfd(struct ne_enclave *ne_enclave,
> +				 struct ne_pci_dev *ne_pci_dev, u32 notify_index)
> +{
> +	struct ne_notify_binding *notify_binding =3D NULL;
> +	struct ne_mux_binding *binding =3D NULL;
> +	struct ne_notify_binding *entry =3D NULL;
> +	int rc;
> +
> +	rc =3D mutex_lock_killable(&ne_enclave->enclave_info_mutex);
> +	if (rc)
> +		return rc;

[ ... ]

> +	binding =3D xa_erase(&ne_pci_dev->notify_xa, notify_index);
> +	if (binding) {
> +		/*
> +		 * A handler that looked the binding up before the erase can
> +		 * take the bit after it and then look the index up again. A
> +		 * bind of the index can run as soon as the unbind returns, so
> +		 * wait for that handler first. Otherwise its second lookup
> +		 * finds the new binding and signals a kick the unbind drops.
> +		 */
> +		synchronize_rcu();
> +
> +		ne_mux_binding_free_rcu(binding);
> +	}

[Severity: Medium]
Can calling synchronize_rcu() here under ne_enclave->enclave_info_mutex
stall other enclaves and device operations?

ne_event_work_handler() holds the device-wide enclaves_list_mutex while
locking each running enclave's enclave_info_mutex, so waiting on a grace
period here blocks enclave creation, release, and slot-pool sysfs calls acr=
oss
the device.  Unbinding multiple queues also pays one grace period per queue.

ne_enclave_free_slot() has a similar stall: ne_pci_dev_detach_enclaves()
calls it per enclave during PCI remove and shutdown under enclaves_list_mut=
ex,
adding one synchronize_rcu() per enclave right before ne_mux_teardown() fre=
es
the IRQs and runs rcu_barrier().

In addition, ne_mux_binding_free_rcu() queues a redundant call_rcu() after
synchronize_rcu() has already finished here, and
ne_enclave_remove_all_notify_binding_entries() queues per-binding call_rcu()
callbacks right before ne_enclave_free_slot() calls synchronize_rcu().

[ ... ]

> @@ -2557,6 +2927,27 @@ int ne_enclave_free_slot(struct ne_pci_dev *ne_pci=
_dev,
>  	rc =3D ne_do_request(pdev, ENCLAVE_STOP,
>  			   &enclave_stop_request, sizeof(enclave_stop_request),
>  			   &cmd_reply, sizeof(cmd_reply));
> +
> +	/*
> +	 * The notify index of a queue belongs to the slot, so the device is fr=
ee
> +	 * to give it to another enclave once the slot is freed. Take the
> +	 * bindings of this enclave out of the xarray the handler looks them up
> +	 * in before that, or a bind for the reissued index finds the entry
> +	 * still taken. This happens whether or not the stop went through,
> +	 * because an unbind of the device tears the multiplexer down next.
> +	 *
> +	 * A handler that looked up a binding of this enclave before it was
> +	 * erased here can still be running. Were the index reissued under it,
> +	 * it would take the bit of a notification the device raises for the
> +	 * next owner and signal this enclave's eventfd instead, so wait for it
> +	 * before the slot goes.
> +	 */
> +	if (!list_empty(&ne_enclave->notify_bindings)) {
> +		ne_enclave_remove_all_notify_binding_entries(ne_enclave, ne_pci_dev);
> +
> +		synchronize_rcu();
> +	}
> +
>  	if (rc < 0)
>  		return rc;

[Severity: Medium]
Can this leave stale mux bitmap bits set for queues that are not currently
in ne_enclave->notify_bindings?

ne_mux_scan() leaves a set bit in mux_vec->bitmap when xa_load() finds no
binding.  If an enclave kicks a virtqueue that was never bound, or kicks one
after NE_EVENTFD_UNBIND and before ENCLAVE_STOP finishes, that bit is not
cleared here because only ne_enclave->notify_bindings is walked.

Once SLOT_FREE lets the device reissue the notify index to another enclave,
ne_set_notify_eventfd() consumes the leftover bit and delivers a spurious
eventfd_signal() to the new enclave.  Until then, an orphaned bit within
max_bit also causes a wasted xa_load() in ne_mux_scan() on every interrupt.

Walking ne_enclave->devices to call ne_mux_drop_bit() for every notify index
the slot owns before SLOT_FREE would clear these bits too.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D28

