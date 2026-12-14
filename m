Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5229606A688
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aePTWf+4
Received: by kanga.kvack.org (Postfix)
	id C892D6B05B1; Mon, 14 Dec 2026 10:07:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C392F6B05B2; Mon, 14 Dec 2026 10:07:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B28866B05B3; Mon, 14 Dec 2026 10:07:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 323716B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:07:53 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 76E41A0E8C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:07:53 +0000 (UTC)
X-FDA: 85542918426.23.6FFAF84
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id AE27D20011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:07:51 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aePTWf+4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797260871;
	b=5AQqVniC2Rj5YQcjp2gfKKIbAyw+KxJw2EaHS7J/iNME7b+e4PSOutmK8H1kUNRySkr1/6
	y4p6kqGBae4Ac2s6LbwPXQT2wBBHtwbv6XeepNaei5Bz4c8znz5osBPCXRw6OBIjVd7P4U
	/8n2qpxA0ftwC2T0j/4oKSLpnw607pQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797260871;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TtHU+qH6BwsjeE0b6ARLY8dygL7GautoM+otju5CwkA=;
	b=F2m+avHdUFQSQlLIj7PH2z/a6p0o6giqF0uwEoJ3qugzQLP4VZx/RUfnm6rm/eZ7qWkR6o
	hUG+YwJiq+qvoB6Za+TU3763DM6BaOqob1ms0+WWSBVnoueglOvmVut0rvZjBFVzPX8NKy
	az8X/wH94EJZaNZilYW+4kBqUARpyzw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aePTWf+4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8AC4D4116E;
	Mon, 14 Dec 2026 15:07:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117E31F00936;
	Mon, 14 Dec 2026 15:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260870;
	bh=TtHU+qH6BwsjeE0b6ARLY8dygL7GautoM+otju5CwkA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aePTWf+4k6lrnb6NTcOkrLv/NJrdHMUkZQIky4SiCAHmxX0OEI2uqxgPHIg67drvM
	 leMV2emUZ7hW1k9dgiHKpz2t0Z+xO5NMH0h+8AP2mtVSkwXqaRBwB9YPO8gMINEmCp
	 urfli8f/iaZ+tHyQkF0HYrXTQX7iHGXEPziKC1G2ac1ljiFNWhkH9fJ0fh11pnP7IJ
	 d9DIX+U+Hl4iNtXyCZ4mBTp5juLbg8O9nbC/vkUT2fVu6F0oxlY8vFAne3DaqIYVe0
	 aQwVJg785gM0MLKWwB3X2W/c7HTS7uVO1nUGH6f8BC1ixPsQz0LdPhAJfn8lT900J4
	 Z83GvmmRg9Qsg==
Message-ID: <sashiko-outbox-268810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] dax/bus: fix self-deadlock when
 devm_add_action_or_reset() fails
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org, "Dave Jiang" <dave.jiang@intel.com>, "Alison
 Schofield" <alison.schofield@intel.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Pavithra Prakash" <pavrampu@linux.ibm.com>, linux-mm@kvack.org
In-Reply-To: <2eb7b4c2051bce0d1e97903eee938e013cbdd4b3.1797170921.git.ritesh.list@gmail.com>
References: <cover.1797170921.git.ritesh.list@gmail.com>
 <2eb7b4c2051bce0d1e97903eee938e013cbdd4b3.1797170921.git.ritesh.list@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 15:07:49 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: i7meaeb38sekwj7j8nrxbbbm7jedp1qa
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AE27D20011
X-HE-Tag: 1797260871-765020
X-HE-Meta: U2FsdGVkX1+KX4lUCkR2m7eGqZ4TAICX8Hy70s005jPxNWqKWWFEp+Fn85U0+Kke/K1PqHW4D8Gp0Io2mvJol2lnTuCucYMhXkJ4VPD5K6/JSveaU2JGAwAEVDXSDaa7TzkblXiV0pUO0kR0kbWHGU5J76IkUCUYkLrUIwQwVo3BivKv7t778la1EP+6k6ufrQQ0gsX20h4E6d7MfIYC0V+r1yLhMfF+FFXWarFOPbQM242N22WgQXjoyYI+/cabLdUDV5t8GLH3EedsKK03NGqTXk7lPUjc6EyN11TWqC3hUNrL840txw2M9Kwdgk1JIAyuTpjquuZg7GCs0oWnX7O3TGwRBSB9R+sEPgpQz86h4EMw73KFES4Oml4LincVKBxVcr+1Jt0oEG+KYtm6hZRVRg/NRrPB034BuGwsVKq65pXwg5YZGBZwWVB/+nog9GYoALUvkMqkvNsiH/84y2uitjHMXMgHXaf+UY7kvynumOnExRzfhnGZL6Wr5rWQcmmuj5SjmDjEH79LN8bbk5K3vd/UuSFXh22YdZtekfC4i66Tfgy3K8Egxt0M0UK6fIaGbNyCiN333A3mbq8tMw8rP/DwzkcAiUkpmcDOW5U2AZklB1z4pRpB4wwhaFUGFBOsvntwpDkCOefiAiMgqEeqVLfrEQVdvKTYo4E6sctnB3S80e2RwegKnCx1jE1HabVrnok4N6U38P7akktwanND6DV2RKIxsgrb8uW/nLU2D2aMTdCzHk5zRDpvphdzjo1uZZsw8C6ZF03qrLm1GXRIjerquoGah5uHGp0Gc2HvPD6gCKihC7zKvr7+pfAlw9b899jehXtOm8wacUvfaqKj5IjZwd17o+3J9EGxWOIaQbik7X/68gaOw9gPJAJ0WGkR7ZG0iljGxsWZzLlHIl19x/+Ez602Q6gWoHY9PeW5LTp98wqizTFjQ+ZV2E0V3AKa80gkQOxybcOUpjW
 gtSrkJxV
 gCHS0spJ2uvjNehe89Nq6pzHBXKWTLY5XsMUazSUls0zfx1N1N96oUfN2serhCaVzp/TNuoLiB7SkV9RutDdOs5JYyXWsMqCxO07poBZ47HOGtRSIbzQVCf9O99RUJZ/KLh3caoh0hgSV7/spAlUvXwXgYMEgNZN0QaRJqGPT7FwrLcE9V7ZwmAHqDX/QbomCTgC3TF8N12ebt+eTAUTHFmsJGkCvFnBou/ZvkyLAvYpIa7HAtZyQ3GabpbK8md2blkC0btEhSJCe+HjfWouctSEw5zYM2fRJxNgrcCgJ1+oEdJNj1ILj+gzrmUsAB267W03zyVGvWq2ffi+rOcbsNYsk4/leg/6F40wZwQ4OesvP8rISv+iGd6o7NHk8aj2RBdvy8UGESwQpESdxZdmxWZQCvFm4f/d3P8EQLxb++r5G+LxhH2/po1WPKJn02CcAh1EN/qtrb8vAAYzAm/5Q2lNn6UdmML1yFEnMAabZPGGMA40XQYIWp8o6W89j0NcZEFNdYRIEfBTgSZ5uh/jWVdutc6E8inyWvme5QHWoyfoG6CPsEIuY0vnZf0P6VdmyqA697r47t805X+eo6mBEfBSFQ6rDYxlskBmliLCjQT59//+TXzy6aimAkC2cK1jhAuiUkqHjZCo6syaXzNB+3tnRj4/lkvBMLHBRW69tJ5W78eO9LqGPfRiMgcysNee9PdjFmK6Zf28l8Q7Ix8cYJ4T0USdPq76xSgiT/zxzsZ9HFSI1YghDOfOWWswX3Z644eyDIKmSa/FqEPjUGkhCMMFzkH4NzTDoYrnyvmVnpb1JDtt3jA/LZciiO/+c7WP796BvR+VtJBxGxX8eOhfEMhcr51x+7Cv1lftZ61MMYau3spg4QwulazshHmjc2JmtXd7t3Av9p+JIJCuW1I2BFnfe0WwY1HIJL/V4L+Jts3ZaL6deO/83NjZlYA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dax/bus: AB-BA deadlock between dax_region_rwsem and kernfs
  via device_del()
- [Medium] dax/bus: unlocked kill_dev_dax() before device_del() races
  dev_dax_probe()
--

commit 640edb3076a7e2a2787f677fe332191bfe246dbe
Author: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

dax/bus: fix self-deadlock when devm_add_action_or_reset() fails

This patch replaces devm_add_action_or_reset() with devm_add_action() in
__devm_create_dev_dax() and tears down the device directly on failure so
unregister_dev_dax() does not re-acquire dax_region_rwsem.

> diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
> index c37f6b946f97f..d37720117ab12 100644
> --- a/drivers/dax/bus.c
> +++ b/drivers/dax/bus.c
> @@ -1543,9 +1543,12 @@ static struct dev_dax *__devm_create_dev_dax(struc=
t dev_dax_data *data)
>  		goto err_put;
>  	}
> =20
> -	rc =3D devm_add_action_or_reset(dax_region->dev, unregister_dev_dax, de=
v);
> -	if (rc)
> -		return ERR_PTR(rc);
> +	rc =3D devm_add_action(dax_region->dev, unregister_dev_dax, dev);
> +	if (rc) {
> +		kill_dev_dax(dev_dax);

[Severity: Medium]
Can calling kill_dev_dax() before device_del() clear dev_dax->pgmap
under an in-flight dev_dax_probe()?

Once device_add() publishes a dynamic dev_dax device, dax_bus_probe()
can bind it concurrently under device_lock(dev) without taking
dax_region_rwsem.  Because kill_dev_dax() runs unlocked here, it can
clear dev_dax->pgmap to NULL before dev_dax_probe() calls run_dax():

CPU0                              CPU1
__devm_create_dev_dax()
  device_add(dev)
                                  dev_dax_probe()
                                    dev_dax->pgmap =3D pgmap
  devm_add_action() fails
  kill_dev_dax(dev_dax)
    dev_dax->pgmap =3D NULL
                                    run_dax(dax_dev)
                                  /* userspace faults /dev/daxX.Y */
                                  dax_set_mapping()
                                    dev_dax->pgmap->vmemmap_shift
                                      <-- NULL pointer dereference

Calling device_del(dev) before kill_dev_dax(dev_dax) would avoid this
by synchronously unbinding any active probe before clearing pgmap.

> +		device_del(dev);

[Severity: Medium]
Can calling device_del() while holding dax_region_rwsem cause an ABBA
deadlock with sysfs writers?

Both callers of __devm_create_dev_dax() hold dax_region_rwsem for write.
Once device_add() exposes the writable attributes for a dynamic dev_dax
device, a concurrent write to size enters size_store() under kernfs
kn->active and blocks on dax_region_rwsem, while device_del() drains
kn->active uninterruptibly in kernfs_drain():

CPU0                              CPU1
----                              ----
lock(dax_region_rwsem)
                                  lock(kn->active)
lock(kn->active)
                                  lock(dax_region_rwsem)

 *** DEADLOCK ***

CPU0: __devm_create_dev_dax() -> device_del() -> kernfs_drain()
CPU1: size_store() -> down_write_killable(&dax_region_rwsem)

This stalls device_del() and all dax_region_rwsem waiters until the
sysfs writer is killed, and triggers a lockdep circular locking splat.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797170921.gi=
t.ritesh.list@gmail.com?part=3D3

