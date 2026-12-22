Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBAA7606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HoNo0z5C
Received: by kanga.kvack.org (Postfix)
	id 7C11E6B05B6; Mon, 21 Dec 2026 22:49:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7729E6B05B7; Mon, 21 Dec 2026 22:49:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 663D56B05B8; Mon, 21 Dec 2026 22:49:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 31D3F6B05B6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:49:06 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 810B61A1727
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:49:05 +0000 (UTC)
X-FDA: 85570238250.22.001C161
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id BDD3940002
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:49:03 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HoNo0z5C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797911343;
	b=XQ9CQIrSiHACgDdbe3w53B/X8ZKhG9UVGW4o0+Ja/nTill9kNv6xPDze7QPqEth+zGyXDy
	2YB2HEj+YVrdvg/JTcBvTwICuwcmkaTwQmEhPADJXPM6LXvU25oJnOvK6cRvyAqmv9qjkP
	Nr2RWg2X8796smrumlWvo0q6qDpcvbI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797911343;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yM7OJ92yJQQeeS4ptQ2J5xSM4aFth45hf/M3g7yn0fU=;
	b=wkzxJw7v+j4CRD/QHofB/veQDKNT88gIItHlZ4S5qK2IzCvQdWLtuvXw6JsVnVwWwsY3aG
	QDmjsP75HH2Mexf/6KB25NJRXiBTx2bep3uxPjIRVDuWeby20bxuhn6Wvs4gZv43wfLDUA
	ZPHQjakFXKRY7g+FKPfoJ+Iv28H3R4U=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HoNo0z5C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0DE8561149;
	Tue, 22 Dec 2026 03:49:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 824981F000DA;
	Tue, 22 Dec 2026 03:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911342;
	bh=yM7OJ92yJQQeeS4ptQ2J5xSM4aFth45hf/M3g7yn0fU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=HoNo0z5C3SciIOtFl/GHotFBTxDI5oa/4evt4p8OCgHkd7EQJKE2kXl15vLxUYGTV
	 NOXr/62qW0Foe1ZrobcohK1WtivKCpSxiymYucagdyxSJ1hZiTwvYTK+XHckuuTBqa
	 8RL4aNfkEXd7gYDjtfnQWxQO7emkSRXcyZGeWu4t9wKTfU8k/i2YHW6MlCnFw33VUT
	 NVyydY4C3XqqPoD5LmtRcGLJFws5Pue6PRDepMNBesV+rluSbNJUfkGkfz8CMtG3Kt
	 h8juVzrL1epmDN1gxCTzWPUkF/PAgKksuLJ7O19Rg2LhXu9HKlgaT/wiFW9Bl4Gwc8
	 bDo9RLgAyq3rQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 00/20] PCI: Index saved configuration space by
 offset
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev, 
 Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
 Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
 Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
 Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
 Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
Date: Mon, 21 Dec 2026 22:48:44 -0500
Message-Id: <179791132439.2593083.15168874456076528964.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2669; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=y/hA7OUTKIoU5b+ffaPImibTLFgMWytyzxSsAyBGgaI=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfMrPjyOm/L1DjmVQNNRqICayez4miF5Fcp0z
 wQ4DOzxGc6JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaynzKwAKCRC7dyhM23N6
 3g43EAC/XB1big7cmzLG3TJl9NZiQtVDeK+xjAJjWflyOao1XGgcv+xEY6EMAZ0M2oP/RbDrPNP
 dG4hIAEt+qgXWslj3Jjo3iQD81hhdjCxpxgkqIYmQmiveUHh89U6tUnSOvArLj9OanSgl0z4xV+
 cx/+WRk+tPvSsVNAEo3y5tJman4WrKZrTRR4IvH9DlrcnLYXLjQTJ9O5PGnA/3SJ9tLQsLAPH/G
 mjJyKM+3NpMN1UflMCyuTdIByE9y3qoFf0H3zhV9nhbpgwBlg+sb2d5OSLISbcbpDHs3TaBV+aI
 sUTirsyGwjDV75/yw0YQEAUXW9eH73rtK+cv61zEEeBNcLJIpFbOYTuhL/MCXS4bzR6gFRvPLl+
 SPIiqYVfg5ZGQDwU55GR/bEQLbQLGRc1yS7nBa+un2l4hSU00d/p/napqnxbmSkw0Wrmi98ohHO
 1XWZfyig67OvcGQOmvfrlQIn8ZRXUvxYyRs0M7sPya57a2ve4es821yrE9ANIZw5WueAhyY6h4I
 p/EMpVHBuZGJR9zA1RYfc8bSBdxtONZovpq8F39q/KKYZRGQBre6t0Fmu0TZA36GhESBq5A9z9M
 n6vHV7dijvWX3hv8/ZSgE5gMsMqRKILDqaZdSZiCKT1ERp58Md6VbzhCbqHkO1EO0xLzmpm44q9
 4EvTNgbfUZrhC6Q==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 3jbfc3w5znr3331num4xmb9fd6npstn7
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BDD3940002
X-HE-Tag: 1797911343-60568
X-HE-Meta: U2FsdGVkX1+CR9CD778aAmYYVlHBLD+0fu2dfLEcbXCAcbSxSzonokAt3YxLvof1kFKzrCMNrnxqAzh0uAQ5GKibDAqiRW7lds2LTiY1/iWmGlPWqyiKPPqYwJ02SnRN9qG3v6UUS+xbCB77py7HTBNempJFPlzJcgH0fce65GSc8aOIo0uX7EcmEleLqOH0j9lsF/7rjBjT6HCQeb7Ok7zdZVa1wk6pvROtlux8ohkJqguVcZ3+YqXKk1tAc0nheW6HNioXe3TuTm0GZwOHnwPgKsRymJvJRn+vrqkuXJhWRBdkK2ulJYc2GdVdwep4VqlYEbn1sl0s+rlsz9v85GMqf4M71ira/uS8s4J+0hsLWfsAGfIEM2AvkGkZ3EQyFhwRiiyNMMAn/XMRlYsAcGrgKPB7YwMZSHmO5xVQ1DuL9eyhNTipr4c75/zvUH6PM0xtDUtzVVxreCCOQEN1YXoSTZNWwWPduDw6FhZHR2jzAPVJYvn4Dm0piRlfulazzHWX+IZrWDZqoExgq7IfgWX/I6taGwn9p8ysOx4yssHMft7vZt7uUjbyKL48bE2LHs0+1eLg+qfRQDf6dwG1l+S03ItzcF+BxYSUuRVp1s73C3zMGNHR1ivvdIVFaxMNa691Vx9iPu22XrOk60ORJBMinvZmWnakXi/127+wLmWzXwnHLJFWepBkC+cBDAfbenFpBrVhKrH5DVgx0O+YIfqcHUJievbMC5KSsV6i9RzIEBQ1VtTcA16IyXHi/3tRq/i+NGM9mAi/EUXChylIOq4jsaSOhxvXhCATvO5YGWShFeIhSM0ImZfRUiPgUO5hdyS3mc1kyiltbmOzH+DxBFCod2QXY6VLeX+NKzyJVac1g/TaQtPyskReXpP1FUI54DhM/OSou05gNYmUWdi++lElOZMPCDEw/Pl5hLCRLV/5xfc/7JGyT/xqxzDaAC9VNuEyj8HlqH6B+s0IOit
 jc4xdO+b
 6SfOGAO1uAheVpq1rS9+6Wi+75PAUbFuhW4ZdNQUwB0xkwnxT54NbZtg73/pyyEIc219q9LfonefVrrWE9IF+8CrG8Ys1BLHBYR/jz63QrwpqXSPD+9jDoDRzMsD9JrwfAliEIttTUVXTEhW2WKKZmVM0gV0OLJa89Uu1Ggze4gRkChy0RGHpj8gAPIAokXnv+eJzsQmeooIoEwC3BDyX74kYO5LuPDpRqYpOEn9JaqLW8x8MqjrhXN+/Ob7t6Rl2dZ8xKw/vOrx74o9WH7TfjohbrvJhl+fSlVpFaMIfNmOh7ze/2Hr56CLpo211r/lKYq9US+a3AVn1zp9GuosKM/QC+crtG7Y7ERKmYKi/wJe8GCFMJK4JyZdrtczK25jK6YtGgkURadXxjnkMVsGzItNlX5raSnT9/hACdRbw74mFvO8A6ulc8jTroUd+W/flo/bfF6exnWhA8PVwEGhFX2r3YPNTfxhiemtII2nQEaODOobtw13LteBvvMoFGwm1fcfZ0gNmIcwp7tg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> This series can be found on GitHub:
> 
>   https://github.com/dmatlack/linux/tree/liveupdate/pci/savedstate/v3
> 
> This series replaces the per-capability save buffers and
> pci_dev.saved_config_space with a single per-device store of saved
> configuration space indexed by offset, lays out struct pci_saved_state
> the same way, and adds helpers for drivers to preserve struct
> pci_saved_state across a Live Update.
> 
> The main motivation here is Live Update. VFIO snapshots a device's state
> with pci_store_saved_state() when the device is first opened and
> restores it with pci_load_and_free_saved_state() when it is last closed.
> A Live Update can happen in between, so VFIO needs to pass this state to
> the next kernel.
> 
> This is not safe today because the layout of struct pci_saved_state is
> defined by the kernel that produced it: which capabilities get a record,
> how large each record is, and what each word in it means.  Nothing ties
> a saved value back to the register it came from, so preserving it as is
> would turn the private layout of every capability save buffer into Live
> Update ABI [1]. Indexing saved values by configuration space offset
> makes the layout a property of the hardware rather than of the kernel
> version, so it can be preserved as a bitmap of saved DWORDs plus their
> values, and the next kernel can decide per register what to restore.
> 
> [1] https://lore.kernel.org/linux-pci/aukvTvnfyAvahb51@google.com/
> 
> The same change also makes saving and restoring capabilities simpler
> and more robust:
> 
>   - Capability save buffers were allocated at ten sites (plus one
>     hand-built by a quirk) across three phases of a device's life, and
>     four of them (AER, DPC, PTM, TPH) ignored allocation failure, so
>     nothing in the PCI core reported which capability went unsaved. Now
>     a device's saved state is allocated at one point during device
>     setup, and a failure is reported.
> 
>   - Each capability's save and restore routines had to walk the same
>     registers in the same order through a buffer cursor, and code
>     elsewhere had to know which entry held which register. Now saving
>     is a single pass over a bitmap of reserved registers, each restore
>     routine names its registers by offset, and the common logic lives
>     in one small helper library (drivers/pci/saved-config.c).
> 
> Outside of the new helper library (about half of which is comments),
> patches 1-19 remove about 180 lines.

The series looks fine, as agreed it earlier, it should go through PCI 
tree, but the live update aspect is OK.

-- 
Pasha


