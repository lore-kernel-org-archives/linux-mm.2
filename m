Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DFA9606A329
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIhxZXi9
Received: by kanga.kvack.org (Postfix)
	id 0CB006B05D4; Wed,  2 Dec 2026 09:20:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 07C8E6B062F; Wed,  2 Dec 2026 09:20:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED3676B0632; Wed,  2 Dec 2026 09:20:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C53916B05D4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:20:00 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 048A41A0357
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:19:54 +0000 (UTC)
X-FDA: 85499251950.21.D2A98CC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 53928180003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:19:53 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QIhxZXi9;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796221193;
	b=dylo6N+LoiDXA+RwLXnGyzOIR8QYTUCVCg3EoHJp0ad9jtIy+Vu8MkdxZ7/A0tlY+Rkv67
	8YVtwet7Yp09D0CczX24V7pKfmKn98OVKkM9oxV8RWTkSd8hPMWauwbYjMN7zVbVF/Cvv2
	Ji8TTvdgkeMASFxzHvoNDJvDP3kX1sE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796221193;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z4ycNy2eD8NiVYInQ0dz0BKhI6uptK9knE0UbFysGxI=;
	b=gSSUzP5AhY95AYZj0/cuyW+8G3EJ8+0lMShbfnNP8D4thEMdHuwOfy0az3vv4ngcfDJ/bS
	n1N1UJWpzGj66qcz5oNeAymTcDbI7HExwJLt/2v++OYltYycVBlGRf/fRRfPsPHaOmdAJe
	4paziUNykAeWMyEsFIoMhvRQGehi/Zc=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QIhxZXi9;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A1D1362856;
	Wed,  2 Dec 2026 14:19:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28C661F000C1;
	Wed,  2 Dec 2026 14:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221192;
	bh=z4ycNy2eD8NiVYInQ0dz0BKhI6uptK9knE0UbFysGxI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QIhxZXi9ANhkGEGiEiOU2SxyNUV/2TUW8Zwz3iqTD6u/jMXc4vRONfR2RaHtFf5uw
	 Esj4ksJ/fw71Ytzhv+CFtVgmMdpxthWbMEADSf/7sfEF4FIXvTMOcy1nG3l55jx/3n
	 bcLfRAFF8PeTPCnVMLE6Fs2D0PMi7MNGbLHMt2Mq8JHYjgKdb6mEC5mFwlVB3a4f6x
	 avpWLDrV6Drt5IdBOVMORU+Xf966of19sl2kO3+TGVXnnAgDPIJkc9CnOtB7difJUj
	 LBXqRbfXNL3zRvNKnXCvAhjTWRxXyUOGv1tH68+wW3djB/080uU3eySM9cT/vye0f/
	 Du7Ra4t7aOLZw==
Message-ID: <sashiko-outbox-245939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 04/10] drivers/migrate_offload: add DMA batch copy
 driver (dcbm)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Byrne" <daniel1.byrne@intel.com>, "Shivank Garg" <shivankg@amd.com>, "Ravi
 Jonnalagadda" <ravis.opensrc@gmail.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Zi
 Yan" <ziy@nvidia.com>, "Matthew Brost" <matthew.brost@intel.com>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Karim Manaouil" <kmanaouil.dev@gmail.com>, "Frank
 van der Linden" <fvdl@google.com>, "Teja Vojjala" <tejavojjala@google.com>, "Pravin
 Tamkhane" <pravintamkhane@google.com>, "Kinsey Ho" <kinseyho@google.com>, "Wei
 Xu" <weixugc@google.com>, "Matthew Wilcox" <willy@infradead.org>, "Davidlohr
 Bueso" <dave@stgolabs.net>, "Vinod Koul" <vkoul@kernel.org>, "Bharata B Rao" <bharata@amd.com>, "SeongJae
 Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Xuezheng
 Chu" <xuezhengchu@huawei.com>, "Yiannis Nikolakopoulos" <yiannis@zptcorp.com>, "Dave
 Hansen" <dave.hansen@intel.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Rik van
 Riel" <riel@surriel.com>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, "Fan Ni" <nifan.cxl@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>, "Nathan Lynch" <nathan.lynch@amd.com>, "Frank
 Li" <Frank.li@nxp.com>, "Dan Williams" <djbw@kernel.org>, linux-mm@kvack.org, "Mike
 Day" <michael.day@amd.com>, dmaengine@vger.kernel.org, "Vinicius Costa
 Gomes" <vinicius.gomes@intel.com>, "Frank Li" <Frank.Li@kernel.org>, "Dave
 Jiang" <dave.jiang@intel.com>
In-Reply-To: <20261201141259.2124188-5-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
 <20261201141259.2124188-5-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:19:49 +0000
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 53928180003
X-Rspam-User:
X-Stat-Signature: q9gdms5bn5set3ka3jyxrch6kj5ft1xt
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796221193-190148
X-HE-Meta: U2FsdGVkX19S5T6PkKJP7qsyyokd+LPHacdJ15SeJbFmjAUOL8zTG2k5UrSH7yh/st+yXjQ/Y3J0VLXWyQvSts1dEt+sseN+f9nSZxsjf107CeBnlrdZNOW78DJg4ikGoAqyNZf5JuOUeDGZEmgPECYsMQDGhN/bC8Kjg9mj2OVAXEpUPSzQoZMIbCE1m4VZOzLzJ37nTAMgrg3jWalEMGvoADfKisDjvdItOwDwr7oDciqX+DN86DHM59Qdf/j1MzJnec3EpgqWTYqJdussU/1ZnyC/9DpmCFqsBDi+PoR2JmGomqHBQfkjVLkIWcukoNK/dxuFJJubFWpVRn8yKm7vwrhtx6brKQvFKuYxqIZMeCjJlyOGlEJBPLPqWzzqrXU6eXM0rgzw4RgELSrOSWe3oHtWMISM/yIYaogPwUmjcYIEVSPDWBUk3Sh03ZuK+KXARvcWHSJn1Sz5N1iAeHFelwvyeyovI9qfKOZc1j7AUIKJpcxZ5BWY+Kolu7FDr+TgSgkISYwbfSmAL9t/NVHUDhCI6YUm/3jQ4ShHfwlXy3d3dQI+5X8KKNN2P6BCfwjjtjNqa/oeuxo9vjbXRLvafrxXWhu7kiMPxdXxFrgBFo5owXttgh3nOc97fmpDfQ7fhbvnmKqa4fSbDlLpnmkIXgIfbyXTezGC+id8bd5uEuLhVF9/zUjEiosUWD2EVi4PgB0OWV3K5rWkEzpX5sD9k8foe6Z3EIaoKrKQg1l7womutTkMkcQETNekVlCTU6g08TOnw0TSCZpetEs9oNejAk1u8yO8EAeoAV0qEXIShav+CqyfEu3o0iBt3LgxZrp5WAf5iMgWmXZrLXx7anPEbntyi266a9H7DWOkPEp7IifeusMN989rnMqXiTcD9/czINpfZR7EnG8F9MuX165ISqQRH/itFHPIx49RXKC8e/n5lQ3V1q7Y3hapTBpP6eja6IuwO3oJg4SaZ4M
 promb9Sv
 ksZDkpj8rf+hXBjBKZOSAJR2ak/dVc+GQ2+G1PyJ6CXD0qoCbsacApstOBomQK8Df4W/lRZi+PsszrSLkziJY1VdTOD3LzHlDVIv4sQKLbLSD8wjkpxEZvIl1eO1c8H1TyGa5wfC5n+G6wTx+vFamgTfrTkgeSd7EAmA4N4C/feKY4poNukUaE3IdNR1S5iCybdqKhZPIyb+BDSDKNl49uKQJdbMm5xFyJW6O8yHb2C5OnU8Asv6cRcAL5dozR5k7ZoYsUC4vDNdZS8K4aEr3ilZ7wmOyhp5fOPactfgkcl/IMt2R5Gr/IUrpK9LnXwX3kP85Ok5qlwHTfsX7FHMje66fADbU4pCpTsZP8HQxkHxnJSr3qwmoHpekFCsKiDOpsEzGLq9UaH9Xa65bAzaKWefHfw4uSD9HhlgKr3ggU9zet8uERvrivBSiBXt98e+A01kVdF+padWorw7dR7qFP78yQM6oJV1b/w4Kcw/5IIC4PL1a8BvH/y1Mw8HuIzoIndSJfSS4vxRgw3LfDfPS2uVRPACtfSyFfBWhsHQML6eCaObQ5zW48c1z33LRUT5MCqFM6g5179JXjyLfrDkGhzq7BNdLpVSSpweKk0O9LuCBor3B3uoQUrNz0QtWDNm/01QNLhIinozVi3rC/jS+FQj/fbR0YdQSHzo0VRyCrEOz9fDdCo2tU7gJZFsiB+NM2FLVJD+376sptk+/xcx3vT8uQWuza4vaALoOaBMiSiD9HScvEHub83+oUBOYh9gdOdZAnk6Q4rMTxRlhGYjQ7kU1urd2naJpD7omDa83pBdHGtBeipNLq1g74NH/TSkP33ljbWjL49JDrHvFZDisntp356jbQtv2Lfi/apODKTnPYNzolq4qoiiiFqYFrfipqgWrMK+hk7XMkHkbMtBxOCqt+mcYjyx8t1AT4mYT82humGt/8Ur/u8e45PzNzClpN16VZjEbFf9XS08=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drivers/migrate_offload: premature registration in
  offloading_param_set()
--

commit 756c8331350631160d2eb5687889ba87ecc81d24
Author: Shivank Garg <shivankg@amd.com>

drivers/migrate_offload: add DMA batch copy driver (dcbm)

This commit adds a DMAEngine-based batch folio copy driver (dcbm) that
plugs into the page migration copy-offload infrastructure, controlled via
module parameters.

> diff --git a/drivers/migrate_offload/dcbm/dcbm.c b/drivers/migrate_offloa=
d/dcbm/dcbm.c
> new file mode 100644
> index 0000000000000..bacbcc6891711
> --- /dev/null
> +++ b/drivers/migrate_offload/dcbm/dcbm.c
[ ... ]
> +static const struct migrator dma_migrator =3D {
> +	.name =3D "DCBM",
> +	.offload_copy =3D folios_copy_dma,
> +	.owner =3D THIS_MODULE,
> +};
> +
> +static unsigned long dcbm_reason_mask =3D MIGRATE_OFFLOAD_REASONS_ALLOWE=
D;
> +
> +/* offloading: enable/disable DMA migration offload */
> +static int offloading_param_set(const char *val, const struct kernel_par=
am *kp)
> +{
> +	bool enable;
> +	int ret;
> +
> +	ret =3D kstrtobool(val, &enable);
> +	if (ret)
> +		return ret;
> +
> +	mutex_lock(&dcbm_mutex);
> +	if (enable =3D=3D offloading_enabled) {
> +		mutex_unlock(&dcbm_mutex);
> +		return 0;
> +	}
> +	if (enable) {
> +		ret =3D migrate_offload_register(&dma_migrator,
> +					       READ_ONCE(dcbm_reason_mask));
> +		if (ret) {
> +			mutex_unlock(&dcbm_mutex);
> +			return ret;
> +		}
> +		WRITE_ONCE(offloading_enabled, true);
> +	} else {
> +		migrate_offload_unregister(&dma_migrator);
> +		WRITE_ONCE(offloading_enabled, false);
> +	}
> +	mutex_unlock(&dcbm_mutex);
> +	return 0;
> +}
> +
> +static int offloading_param_get(char *buffer, const struct kernel_param =
*kp)
> +{
> +	return sysfs_emit(buffer, "%d\n", READ_ONCE(offloading_enabled));
> +}
> +
> +static const struct kernel_param_ops offloading_param_ops =3D {
> +	.set =3D offloading_param_set,
> +	.get =3D offloading_param_get,
> +};
> +module_param_cb(offloading, &offloading_param_ops, NULL, 0644);
> +MODULE_PARM_DESC(offloading, "Enable DMA migration offload (0/1)");
[ ... ]
> +/* reason_mask: set of MR_* reasons this migrator handles */
> +static int reason_mask_param_set(const char *val, const struct kernel_pa=
ram *kp)
> +{
> +	unsigned long mask;
> +	int ret;
> +
> +	ret =3D migrate_offload_reason_mask_parse(val, &mask);
> +	if (ret)
> +		return ret;
> +
> +	mutex_lock(&dcbm_mutex);
> +	WRITE_ONCE(dcbm_reason_mask, mask);
> +	if (offloading_enabled)
> +		migrate_offload_set_reason_mask(&dma_migrator, mask);
> +	mutex_unlock(&dcbm_mutex);
> +	return 0;
> +}

[Severity: High]
Can registering dma_migrator directly from offloading_param_set() leave a
dangling pointer to dma_migrator and folios_copy_dma() if module loading
fails?

During load_module(), parse_args() invokes offloading_param_set() while
the module is still in MODULE_STATE_COMING, before remaining module
parameters are validated and before mod_sysfs_setup() or dcbm_init() run.
If "offloading=3D1" is followed by an invalid parameter (such as
"nr_dma_chan=3D99"), load_module() aborts and frees the module memory
without calling dcbm_exit(), causing a use-after-free on the next
offloaded page migration.

When CONFIG_DCBM_DMA=3Dy, module_param_cb() also runs at level -1 during
start_kernel() -> parse_args() with interrupts disabled and before
mm_core_init() initializes the slab allocator, so passing
"dcbm.reason_mask=3Dcompaction,demotion" on the kernel command line calls
migrate_offload_reason_mask_parse() -> kstrdup(..., GFP_KERNEL) before
kmalloc caches exist, and "dcbm.offloading=3D1" calls static_call_update()
before poking_init().

In addition, because dma_migrator sets .owner =3D THIS_MODULE, calling
migrate_offload_register() from within dcbm pins its own module reference
count via try_module_get(THIS_MODULE), so rmmod fails with -EBUSY while
offloading is enabled and the unregister path in dcbm_exit() is never
reached.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201141259.2124=
188-1-daniel1.byrne@intel.com?part=3D4

