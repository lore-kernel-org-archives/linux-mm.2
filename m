Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1567C606A68B
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzbNQMFy
Received: by kanga.kvack.org (Postfix)
	id 777CE6B05B4; Mon, 21 Dec 2026 23:22:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 74CB16B05B5; Mon, 21 Dec 2026 23:22:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5EF936B05B6; Mon, 21 Dec 2026 23:22:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 387F96B05B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:22:47 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8EF05801DE
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:22:46 +0000 (UTC)
X-FDA: 85570323132.13.378268E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id BAA69180012
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:22:44 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YzbNQMFy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797913364;
	b=tPnRS1Mg5qWso4h2/arC12H/i4gGoQNeFi+BSe3Ps5iVGqBgLcz6LCeaSvs9YbpAOcK9kQ
	YyOpms8Nrgbk31jRVHEuKM4XcMyIS2b67e0sB818jCOXn8VG7IFAja6pzph2RQ1Ktg+vU3
	4+/mliBUSAG3B/40PG8XG50D3f9LxqI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797913364;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mn4ANb6XE7Jc6OSTfsj19Y2UD52Uja546chpHCEjGmE=;
	b=fwoHritvDnAWv3SPZqnh+5SylR8C13XDyq4KoOAuag2qqNYA87nMqHg6Nhqru6eSXVZtWh
	KfnCvPuhRSKSKNscE1TkaneGU7ph8d9PWub3xZWXfm3rbLHJU8yAuXORS0P8IM5bPFTVAL
	EkJ0sSFMIjOQh9+vR7LM19cOXAZzoRM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YzbNQMFy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 12D3544D98;
	Tue, 22 Dec 2026 04:22:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9DB1F000E8;
	Tue, 22 Dec 2026 04:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913364;
	bh=Mn4ANb6XE7Jc6OSTfsj19Y2UD52Uja546chpHCEjGmE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=YzbNQMFyZFavquO1JQxazFV2ow+K4huTsCDgz11Cyn82jMRk3rpscWIzohUdCwAXu
	 x+69+b86qoiMEEbA5EOHrEvo2s1+itAa2eEmqBGQdRsfIM4UXbsJh11J7FWhOa0pve
	 y8FvrNb3uhnvrdaPcjyTZyC+z7vdh3zScrBBQy6HYuWq0y5llrniFy55PajHFg5afd
	 dYoW6xVLy1JqdFMvVd62Ur8QJaw2jirwBhqAWPcPxzZUju97paeU9tsDITl6f1qduR
	 BgeHtvldY01atw3osGFUEE6yySiRLIh+dNz8PfSwaofUIcTgFHex4txLBOL/FsdZO2
	 c6vWqcikcQYbQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 03/27] liveupdate: Export symbols needed by modules
From: Pasha Tatashin <tatashin@kernel.org>
To: Vipin Sharma <vipinsh@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, kvm@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 ajayachandra@nvidia.com, alex@shazbot.org, amastro@fb.com, 
 ankita@nvidia.com, apopple@nvidia.com, bhelgaas@google.com, 
 chrisl@kernel.org, christian.koenig@amd.com, corbet@lwn.net, 
 dmatlack@google.com, graf@amazon.com, jacob.pan@linux.microsoft.com, 
 jgg@nvidia.com, jgg@ziepe.ca, jrhilke@google.com, julianr@linux.ibm.com, 
 kees@kernel.org, kevin.tian@intel.com, leon@kernel.org, leonro@nvidia.com, 
 lukas@wunner.de, mattev@meta.com, michal.winiarski@intel.com, 
 parav@nvidia.com, pasha.tatashin@soleen.com, praan@google.com, 
 pratyush@kernel.org, rananta@google.com, rdunlap@infradead.org, 
 rientjes@google.com, rodrigo.vivi@intel.com, rppt@kernel.org, 
 saeedm@nvidia.com, schnelle@linux.ibm.com, skhan@linuxfoundation.org, 
 skhawaja@google.com, vivek.kasireddy@intel.com, witu@nvidia.com, 
 yanjun.zhu@linux.dev, yi.l.liu@intel.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261102153656.1431701-4-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-4-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334514.2593083.7814062695648240884.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=332; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=w3dJ5WlwJdTMb7tvYRw+7jRRGbsv8uWmi7bkp2rVgg8=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsIeA3ylwQa5Hkcg91YRXjo0eLVVz5QSCU1e
 nI9yIk884WJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7CAAKCRC7dyhM23N6
 3gWmEACIkPITJTGs+6m6rbBl7U/K5oVJ78hfLiIXb1YkZZEjgmv1cUDLBPW0c54V3dNuZVE/ogN
 EfjXnBA0EIEiYMecPMSleNsX8hv0gK5ACMiJswrM0EckkFei6p+VLWJO8HbPe7r1hdkPjI2KATY
 19Qtc+/RTQvlIKKzvrNTJS01KCNCQZiUOry69zk2ry54bJnQUPn2M8gM64fyQy+2T6yNhMgmPmB
 cscC/AOYIA938Htm2Ir8mHDbwm8E8c33bvhrbqSWaEVQo8KQzgwPDVMraTkl1PfCIA8Z8PNEWUk
 hVvXXsgebCzfzJslHyqVMRIvlRKEDrQeRKRZorpd4IofOf4VU55ETH1Ugxr8XZvUStIXxNXXtLc
 K3LXAvUT31NzAscNlTI2Wos//iNno3MwOEbhOLOrvKUJ0Ed32ues95kYgvBPkoMRmYmQR+KYO18
 cuHo1QopeBLKAOYtZ97DR/jsyhw7otZwO3tjeCYMV0gSU8zFRERn+5nAdpW63pzsKlEW8+Xgedv
 TDKk/Of6h+3qc44d9jcH0ucSghgNBogqIXfNkZVFryEFXfYZaLtevtkMrndZy5n7Od/hr+WLW1Y
 2NyzEMIIoUJyzLK4xLguzHCLYC+GpV0NGbN1tGuFJQIBkMfQyD8k00PY7BvL3eabqpyJ/L8PZ5y
 LqG7dh7yh7TeVrA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Queue-Id: BAA69180012
X-Stat-Signature: uiq9qufnkh6rup7kmgbhsmnsc7rizsnr
X-Rspam-User:
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797913364-294367
X-HE-Meta: U2FsdGVkX1+7eAmenxArFtKvKKIOhWpxbVnPenJT3V0/DFb2QnunNOq/qngj90A8WuaINV9GyVvct2q0c3gUsqIPIAmW9C3mIQ1Gl0GLkcmtDvLGRxu33s8s41RIoBNKUDHM1LcJsyQiftx/dAdx+10+ZrMvVig4kd9B8qr3uZiJsbllpc4MsXerKV6Sz8rCLrTuW2obBBAsflAWCwXMakeW7fcjXkVlQgyXk01b4bwGR0f9Fl75mlf10czYX8vBKhL6Zx+YLZmwP5NCTPu4wg2jDuh60xnaOqIG6d03B1cykvv02m8+rfzEVV4Vb8x4UpjVWgy/C3QWOmcBfPg+bwdL+H5ArQJKSspbV/qWV3jnkPjq4x6uclmJr+GOLiQDZaaR+ViMnJyNWXpiqHiSfj2nVBHs9ozyF6zRX6Oyu79zTe4prTXcQ+iE40UQPo7CBSYJ1FNqDTbU2TMdJoEmHEXSNpQ8IZpNhXoy7M8wcJir3vLPNFtv/AA/fIhEqrxpsAyzDFr6GdNxlx5ResplRwcm6g+/sk3y269KXDzFqE8urcHImZqYiQWOXlqkO7nZeepV79Tpi0juXYA9aToRjFBMOWsYYW7VGrgJ6lmKhQfn8qAuC0E3ckBDQwUFX/K3QF7jNGID/vGM5MIvwn0IjYz4mOiZCtkoDvmYjwBdcRYvV90FZzgs8TbptX24KkA6oBCjonQdbpb6eqNvl27IEpQGlCYErKMHMo+vsacTjr8aXevkmU8Z7zwxR+T+8kLEJicvcdnNqMJX95IJ5I0R61ZBDTNdh6cbSHTxQYntDfUbSkUB/lO6lqV3kLZSw0ykwJKogNPnEtlqBTcXracTib60v40SpyB4FzSC7vY6aWbhVTb5EouRHkRaqpNg+aLhzAt/6dpCkY3Eq3GYC7bN78vyIl2/dPW0mbi3jS9Hospmca4u0q/xNwQ9/Qdx4wxyukIUPct7caREMgzmYUW
 E/rVzoka
 M+7tDHrk+NR/rmk2rCD41k6rcem3RxrENR+bFIwbGf7l4bQV5CEsu7GkO4AQ37cCjx315DeaBPMZ9WDkspHI9eOv07wUBefo7aDMUzfa5+j5U7XelbaadAfpOmMg9/6383cnKtH0ANltURY/+eV/kbM+WZ8BuW09YZGVmtB8XG/Nx0rOlvNWbdVVe4bO8b57E+1t3Yg35Xo0bAhW791yJFsT0qX0XQnmHOZ2BcjQZ8ih13skLBCSN33qRPxwplHhEGxwzKoVmozAsS3D27xoiEEp71UKD+sDK3OmKxAM9ea1ZtfmHyDqTGbxQ15rzCr17DVHIlB/ZMXB7lHnzmW2PAY4BwQnyWlqSVQvNl/xjXbc6TbwWaKuiWQypzvVtWk16aB/ANOgNlULbpmEgKDzWJ3aHEkaWsDSKc5U4n7CmnU5KwXi6NNxII2vIecrpXgklda270TkIrrZT5jktWa8vvekEC4DOIKa+d+rRiNInFMcaQsg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 02 Nov 2026 07:36:32 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> Export liveupdate_register_file_handler() and
> liveupdate_unregister_file_handler(). All of these will be used by
> vfio-pci in a subsequent commit, which can be built as a module.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


