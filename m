Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9EB0606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5cnk8rS
Received: by kanga.kvack.org (Postfix)
	id 0476E6B05CC; Thu, 17 Dec 2026 05:20:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EEC6B6B05CD; Thu, 17 Dec 2026 05:20:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DDBA96B05CE; Thu, 17 Dec 2026 05:20:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AB6596B05CC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:20:19 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 018A0140293
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:18 +0000 (UTC)
X-FDA: 85553080158.14.33CF827
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 487334000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:17 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c5cnk8rS;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502817;
	b=8cJXqoIOcnWnTJ4kljYmQxEuIyl2gbCCjkPP8c6Grv7K0vm92GOAr8HzHERaV1O9JsUBuZ
	QTMxZsEXpxN+SZBmqrIoS8qoh8NSu754mbMbReTaOZDnYJEMOjouTWMjucO9OrWtV45QQY
	A1uo+5iOH7r6aHwkJZUpLZgBgJBs/HA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502817;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kvdzrYg0e7AjpGxoM7dRVAiHRghsNQQz8cHRGL/izjI=;
	b=3pJXbEsoVV8DEkaJxB4LV3sB2u1BOHHale+/ibsoOTzH7HE8IB+HkaDcxHs9/vfAZX5oh6
	kTQVdMFo9RqTmOktOAkDmsKlv07kTKFhEuXr+3c/rYS+FW3ArBsMbvuzjBv/Z6Y7NrRD7Z
	hUq4lnkuFeHP4sYdh8HTbERZSzDa+zY=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c5cnk8rS;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9BC7841695;
	Thu, 17 Dec 2026 10:20:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4C231F01566;
	Thu, 17 Dec 2026 10:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502816;
	bh=kvdzrYg0e7AjpGxoM7dRVAiHRghsNQQz8cHRGL/izjI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c5cnk8rSMJ8qSYSwx9mYrwDPzuNocTyIQysAHQJdzzosY1zNPK3hezJfMSljCOpZs
	 BXfm0sIHQRfe6qWeoFb2DmMZnTB9hRG9OzoKXLlRV90iXLGl/e5nUYki5SPu5MxuQL
	 ClUq2TZKkt/Qlyefe1kZG5kV4zBN98BLMreXGPnWw7Sm/uOQOauB5sBhQNzcfYPTaJ
	 tktT6AvzIfH+DIO638Vn5ocpaz5rQrr4PD9crTMGguVXE2cw+M5jzKGKaQUW75amku
	 pB8DuwZAKQVYGSgG9sre8AJKnUJhmdfCVAVeiyUOJYuaKd0OYXv4sU/+WX1f1boexY
	 dajgyUWqID08A==
Message-ID: <sashiko-outbox-275008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 36/40] nitro_enclaves: Add
 NE_ENCLAVE_PCIE_HOTPLUG_MODE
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
In-Reply-To: <6e70535dd2702efca6d12f9c36bb206b5922eb21.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <6e70535dd2702efca6d12f9c36bb206b5922eb21.1797067768.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:20:14 +0000
X-Stat-Signature: qniyyxjmqf9eihep5846aeupnos5txmn
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 487334000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1797502817-317615
X-HE-Meta: U2FsdGVkX1+vtINRGjxPyNmRV0Ny8fHg7/auoFlIOCrX5cFPItXE7fxTSoN5z5Rg+rt+FKf6zePTwhAVWM8ua4Ae3GDdCa3rdvVx1I6iZmaAw6S9KUgEmaf5TfLI5K1uZK4plXg8C6BZimp5HnoCGWZwOJwXL59lrlpVdvnMU1ioCvzYlbqaqHwbNH1pcpdDxs6GX5vq+Dhn6W8xakNKbxNB1GYUBDvosqEgcI/5HaSkghytrsbsZ1i9GUshkL1z3pXe1Xs7jhqQ8o2TysEhqcTMOFZrV+9KQG0hI2LqDj/RmhMlPXLr7DGjPGxdB0w+oCR68dlxSXbYaMnQcd7ZS16Lh2dRd3rNnEPxs+aGRy+HBEaPm4Bxq3Eev+O+uJWjOibGUsl8uS4jEiPWFnYcK/JiLrQpCAwK+UdI00/6N/JSuuzlB67j3mNSOKxpd0+LsqP6il6bPoHPU6NWXbo+6XPybrhXhZq4OBKimJvHbl5n4KbULv63/pCAltT5gXiPl5FbOYEXCAnuBX4CceZk5qGWc0aLYQuFFLnBU27Jo5SOK/y/oKlTblN9divr+ZXITsFptutSCQ30FDtmBlqHtVO3Cy/3C+RTWMfHthS5vXTvkYIkMUZ2QMfryyVy1jOMOUe4446acxalzEZzX6iqqVyvB1r7EsU8DOGDKMMvSIufhJhuI++uG6uRPqMrbT6Zvc7AFzOCUDJX7qNjdUJya/mUJLVBDmzGW4qA45ChZNsDGrte/RGhXAQXUI7kiVmThMvWqsJxTiCv1QoVXHHW0RethdIZlg8VxaczdhYej8zwFBD/6Xvi9Or5EVOGHenIqmrNENzJEzlxSPqz4xJqIeP9NRtAdXCbR34bV6OLSJknctWsSbOHZBk81El2CPpj6JstNpn3S+RpEZOpnJz59OI8uju+lGtdPQR8TqEzx62Og78YliykFdR+4AGRx3+3v+xvhIgl5wA7YAsjAbe
 30eIIKOV
 iruRCf5xBc1gi07opSR5yqyRgUMGPBECNM5rknlvYDYxcGCL2xTZML0BM6zsFg9a4/tpgnqEIyFwHjMNwVFKbk7/Np50DcHikkHpv+AArvtN0aQhi4dfz3Q/Qpwpv2WTOwiHReIF1ULcbGRBEatI1kMDFfzFw0FxO8U9FNHYwQbeM88mPFhoo5/GbWOSs1ItdAEuiS9GNVqWjpatfAQrtU83G7JHWkaO5YoU6q7rU2kwDs6sqQAdQ9E0PsAStpPmQu0P/kGB/5o+upHhXW3YixNIe4+301715GnEiMTu9UYZrYKIFd6i8hgqv7jQoS7hm/OQXuVRrcsVdQEAHBUhlx06CBd/4O75KV4dbJlIfmn7pNpXCVqDLK9jdzs/dM9PH+c6NAuTwBWn98jn/Q+S2fFZBlFY9CaSxxmWgawToS0EysdaKS2wRupR0UzryxoOUeH7aJ1Ei7fjK4UyqEsN494pljtsHNCpiSrw/PDhAV1m1t2WRZXSNu5jcW27JAPsvMwIMCUyb+lpEYKybxMBiwIsqxfFojUGv79IbX2ZfRS0OmW/mcX5cVoqBZaZN45eMjA79ZwCIzXgpDEaj4xvigI38SdrknNxW1cgR7n6pM8gdYlUDwjq3/2fknJ8dMpxjrMuGSRet8OOoFSMEQPFRkvisqI9Fj+9I/nvuWNlNbwzfN3SoOtRItAMUXtpkC3xKMGxQyXrixKenxAKnqNacSt5gOC08xgA3jdKnkLJnEAASM3fNxPe7gElrGhh6s7vkjgcAn4q9y+1t66IQ978NPyCCpQXzhqQlJugRwNmyfpiEtrGqoXCqS0bFeAMNbZh1NHed
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nitro_enclaves: running NE_ADD_DEVICE holds
  enclave_info_mutex across RPC
--

commit 1f584993e8c8b9cb222aa3bb86bdca555d97c503
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_ENCLAVE_PCIE_HOTPLUG_MODE

This patch adds the NE_ENCLAVE_PCIE_HOTPLUG_MODE launch flag and allows
the NE_ADD_DEVICE ioctl to be invoked while an enclave is running when
its slot was allocated with that flag.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index efd8cfa375f7a..c54a3aa1fd3be 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
> @@ -3106,7 +3106,14 @@ static long ne_enclave_do_ioctl(struct file *file,=
 unsigned int cmd, unsigned lo
>  			return rc;
>  		}
> =20
> -		if (ne_enclave->state !=3D NE_STATE_INIT) {
> +		/*
> +		 * A slot allocated to take a device once its enclave runs
> +		 * takes one in the running state as well. An enclave that has
> +		 * stopped takes nothing either way.
> +		 */
> +		if (ne_enclave->state !=3D NE_STATE_INIT &&
> +		    !(ne_enclave->state =3D=3D NE_STATE_RUNNING &&
> +		      (ne_enclave->launch_flags & NE_ENCLAVE_PCIE_HOTPLUG_MODE))) {
>  			dev_err_ratelimited(ne_misc_dev.this_device,
>  					    "Enclave is not in init state\n");
> =20

[Severity: Medium]
Can holding ne_enclave->enclave_info_mutex across ne_add_device_ioctl()
in NE_STATE_RUNNING stall ne_event_work_handler() and other enclaves?

Previously, ioctls calling ne_do_request() under enclave_info_mutex only
ran in NE_STATE_INIT, which ne_event_work_handler() skips.  On -EAGAIN
for SLOT_ADD_DEVICE, ne_do_request() drops pci_dev_mutex and retries for
up to 40s (NE_CMD_RETRY_TOTAL_MSECS) while enclave_info_mutex stays held.

If an out-of-band event arrives during that backoff,
ne_event_work_handler() blocks on enclave_info_mutex while holding the
global ne_pci_dev->enclaves_list_mutex, stalling event delivery for
other running enclaves and blocking enclaves_list_mutex waiters.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D36

