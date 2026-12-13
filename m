Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01BF7606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 11:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnNodkmw
Received: by kanga.kvack.org (Postfix)
	id 84B556B05B7; Sun, 13 Dec 2026 06:28:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E6C76B05B8; Sun, 13 Dec 2026 06:28:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 685B26B05B9; Sun, 13 Dec 2026 06:28:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 40C0E6B05B8
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:28:21 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BEA0480D5E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:28:15 +0000 (UTC)
X-FDA: 85538736150.17.F5EAF41
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 232FF120005
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:28:14 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mnNodkmw;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797161294;
	b=v+yoA//JWQsj13k3c3GrremQaTDJnrPv+F4X7jQ65hCAwOc05Y5jh9n6+4mV9BxFCEv2Rl
	NlJBJ2YfCVAsCRmNLQZ3nuIT4MGVLQMNVJw5B9vyeoE8rAz6Y8biY7xXq6vAPNZ+S7Sej2
	94Kb6kRBPv70xvAyJ0bK7k8Y6SffFTY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797161294;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SlaQaxVf6hAfcOGNuv+CFMwn8ZbuMxipKAUbhWMD+Os=;
	b=1jov09KdMGYDammOcSzsSgtiXwgRPbmLLoAiK0aTRW0KnXZ0mYdcLmel1L8Yu7iJyUDQS9
	nsEtEAfL6DO7K12NpgQvV1eFmNwSp/suiK9ns3CD+t+AMWbTyAdXvJPFBq+jdn0ZEvPEbS
	jCW1wcZRajURdmWHSCRNTPur6UXdOIw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mnNodkmw;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BAE646123B;
	Sun, 13 Dec 2026 11:28:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BEC71F00936;
	Sun, 13 Dec 2026 11:28:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161293;
	bh=SlaQaxVf6hAfcOGNuv+CFMwn8ZbuMxipKAUbhWMD+Os=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mnNodkmwPLr0hCJqswc64YLeWKPugnvexgpN1CEx7zhfD/1j6JjbxYoK6TkhrUszo
	 nX+F/52nlsnlnQVhygUk1aBH68LJpeyc7b2omsAowV2lY2t079UIX2UIStRA+X8tF5
	 5qiFRsTpVKTXaFPVGr12MfgznieJupcA68a7yZpK448i595ar0XNnQzQGIQmi9/zUx
	 /sXJJ8iuXqnEJm42Iyi5rsqwTRCT+e0mnnaO0jbd2delTWRUht9C2vimCbZtnlell8
	 dXfM1GWbcqDA4sE9kFI4EPA0AR/7OkBYupXNaa6ZGOo2Lb6NQJ2RwifZzcda8Tj/BS
	 9anJoH+3shQeg==
Message-ID: <sashiko-outbox-266678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/23] nitro_enclaves: Wait for file operations
 before unbinding the PCI device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Stefano Garzarella" <sgarzare@redhat.com>, "Stefan
 Hajnoczi" <stefanha@redhat.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <cdc5beb7afe336f43e47b0b6bb67347006d83767.1797067714.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
 <cdc5beb7afe336f43e47b0b6bb67347006d83767.1797067714.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:28:12 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 232FF120005
X-Rspam-User:
X-Stat-Signature: 1iegpwg94rydk9wx41bguixoq5sgpic5
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797161294-118483
X-HE-Meta: U2FsdGVkX1/qkuCffQetE9C07ZeVjWSyUs7JII1CUUWRPGfP9N08Co/JHI3OZWgUdmfM/zGbkW3mRkdElSRg/1Zwsr73O7wOiOURCVdTIns333xfWU1VX9MXxFIYX4Bx+FtSBwLvrQby0Utxu/Q3XxKJaIlOVEcqnUq1xRZn0SITYhfXamr1tj9dRfD05TVSSP4G+lsOVRc8wOx/fXL9Zz8f9RfKO7T9lrLUEkWRPZwT8MYN1WfhD8H0GECJJ7v2kqWxdmqixiasiSH1Zy3jgZ/ZRsq273q5q1sEwFH64KbgHWRspOlJEIdJH+Ouzy2XQo4WU3NfZ1J24cNzV0rE2Xp76B9Lu3qlqsNStXJFWH/tGeiyC9A5Uf0zQoyCKVzy8tXj7MWgTc81diA+pmP1VZbXbtj1K/tTlCTXLgwJZI+NLhIZd5477mVVAPDQfuEa4ZvMbucT3zbbZZ0EueYqh+5LzvQJIY4SI40n1ucNZb+z8b9718lvvQODPux4t8693cXQCEzqBpd2rQJBp/nlWs8cmIfB6N+/dxXaqhJYNd9ilJKYnhi+ZPKq6KpTJ+TOFB7R/3I+IabRmTF6tSme9lnXvgYllr5gnhtojVu7FnDYiADVK4SDWeZ6sbpiXdr72liHC/61Th/nmHp8x8WtBvRE8+ZOvA1Z1xfYsyetM/P6ufRj6uwOHNu49WmPTkXKgC/2FEJYf5VNnrpO+AH5v9todTrrhh5Q2zKk+6Tz2uWmPeP3sV4NJkrb4maTTzrstxGFYsrOik/7WMq25jI2SAhBF1vp4ztJy6fuQPLjiKdC6b+mWHxSlPHCqXDW9eau4Fdc33ZSf/TRd4nELAsEiuhO0sOCJgvmOv1bdOhtHDrmFoFni32Rsu5Y2a/lAvK69qjVOhXT+UUcfL2/JcNK28q982myJzWwSk6UzHdXxMF5sQz0hQyoTfsITD+oNlFZ0ei23S3h6X8Sx7LqrZZ
 Zw2lyau9
 JzrmXze3pg+UPUotVUHzpRgc2KJdOt+7Gk2+Dmmqq0Xss82ROzEo3RhRgZ6iqGAWpRXrGQMH8pP4PhInhyGWwp+MwXgWaBTpoC3HfuB1dEObyFbM+v8rQy/dCtuF2SuKPGbUoVqCQ9qm6bx39Qo/Jr/u9NNfc79nz0OTNDDluZ22tyGxFyumE1H7fVUPio3uhlwDIIVGn7XnIVjJrh2A0XIZJaRHf/jPb0IQ1klADvCZUTResOXriTYVT2ESmp3SkKGChvre8CLBz0rOig+c0rLNtVidomEjCAAxyp8NAG4V8bn7h18qwmGTE8/TkfHcwwYrW3Xd4GU4XIt5uhcw0Sj6s1NJ7AKnupqdMZ6NTFWdj5kH0myidslq0cKKmLJ1f3VlC8t8N5y222w48kFltgEhsWNBx8fEifp1wRzsAYNMEd2G8O6JM6AcnvuiNiSmepb5zoOGcIuliuS+UTUl8YMcagvIcyhVLo16/p+Az67p32GcyWmmqwvh1/bhoRRnFwXVvrKPRj/ZtHdnIUB1RalPK0tt5wmUha+7BdKpFVdd/Ge0oFWcX14lOFxsPhG+EYHjI3arQIlFqbqfDy4XoqAq4f8Orf5iNK/bbh0Md6CEvgAyf4GZy263XAzmTgzF7bWIYmYRsWANvF29nF7nEzFxWwuuXcEKPqWXntPG1f1Mfzm3KGsbCZmzYJptN3CRww9CMYoOo1HUWiKo+2cnyzgc6rKwWPu+yiNexZwohmR1EyTIXDbp/0HLWw4hQj1MM7metyq5VgpPXZD7dLpsp9VM4GYRC7FS96ENb4Gk0oa9xldAZXYF6v5SkosLnCuaYbuF+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nitro_enclaves: uninterruptible down_write() on ne_devs.lock
  risks hung tasks
- [Medium] nitro_enclaves: kernel metadata leak for detached enclaves on
  device removal
- [Medium] nitro_enclaves: ne_devs.lock held across ne_pci_dev_disable()
  on remove
--

commit 183a52a4a53b82a99d74da7ba80d11f2ed303b99
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Wait for file operations before unbinding the PCI device

This commit adds ne_devs.lock to synchronize PCI probe/remove/shutdown
against open enclave and misc device file operations, detaches active
enclaves on device removal, and refuses probing a second NE PCI device.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 93200ad6bf8c9..e170c0a523e6e 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -1610,6 +1647,25 @@ static int ne_enclave_release(struct inode *inode,=
 struct file *file)
>  	if (!ne_enclave->slot_uid)
>  		return 0;
> =20
> +	/*
> +	 * A remove that waits for another release to free its slot keeps
> +	 * this release out for as long, so wait idle.
> +	 */
> +	ne_down_read_idle(&ne_devs.lock);
> +
> +	/*
> +	 * The device the enclave was created on is gone, and with it the only
> +	 * party that can confirm that the slot no longer uses its memory and
> +	 * its CPUs, so the enclave keeps both.
> +	 */
> +	if (ne_enclave->detached) {
> +		rc =3D -ENODEV;
> +
> +		goto unlock_devs;
> +	}

[Severity: Medium]
Does this leak struct ne_enclave and its tracking allocations once the
enclave fd closes?

ne_pci_dev_detach_enclaves() unlinks the enclave from enclaves_list, so
after ne_enclave_release() returns early here nothing references
ne_enclave, threads_per_core and its cpumasks, vcpu_ids, or the
ne_mem_region entries and their pages pointer arrays.

The same leak happens in ne_pci_dev_detach_enclaves() for any enclave
left on enclaves_list after an earlier failed ne_enclave_free_slot().
Freeing these tracking structures while skipping put_page() and CPU pool
return would keep pages pinned and CPUs reserved without leaking metadata.

[ ... ]

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index b1ae8a4fdd83c..6cb0b11e217ba 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> @@ -682,6 +736,10 @@ static void ne_pci_remove(struct pci_dev *pdev)
>  {
>  	struct ne_pci_dev *ne_pci_dev =3D pci_get_drvdata(pdev);
> =20
> +	down_write(&ne_devs.lock);

[Severity: Medium]
Can down_write(&ne_devs.lock) here trigger hung-task warnings during
enclave teardown?

ne_enclave_release() holds ne_devs.lock for reading across
ne_enclave_free_slot(), where ENCLAVE_STOP and SLOT_FREE can each wait
up to 10 minutes (NE_FREE_TIMEOUT_MSECS).  The same applies to
ne_pci_shutdown() and ne_pci_probe().

Sleeping in TASK_UNINTERRUPTIBLE behind a slow slot free triggers
hung-task warnings past hung_task_timeout_secs and panics systems with
kernel.hung_task_panic=3D1.  Blocking new readers and waiting in
wait_event_idle() would avoid both hung tasks and writer starvation.

> +
> +	ne_pci_dev_detach_enclaves(ne_pci_dev);
> +
>  	misc_deregister(ne_devs.ne_misc_dev);
> =20
>  	ne_devs.ne_pci_dev =3D NULL;
> @@ -699,6 +757,8 @@ static void ne_pci_remove(struct pci_dev *pdev)
>  	pci_disable_device(pdev);
> =20
>  	kfree(ne_pci_dev);
> +
> +	up_write(&ne_devs.lock);
>  }

[Severity: Medium]
Does ne_devs.lock need to stay held across ne_pci_dev_disable() and
ne_teardown_msix()?

Once ne_pci_dev_detach_enclaves(), misc_deregister(), and
ne_devs.ne_pci_dev =3D NULL finish, no reader can reach ne_pci_dev or
ne_misc_dev.  Holding the write lock across ne_pci_dev_disable() stalls
woken enclave processes in ioctl and close for up to 120 seconds.

The same happens in ne_pci_shutdown().  Calling up_write(&ne_devs.lock)
right after ne_devs.ne_pci_dev =3D NULL would let detached enclaves return
-ENODEV immediately.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062400.gi=
t.graf@amazon.com?part=3D10

