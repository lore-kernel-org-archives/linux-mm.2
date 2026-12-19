Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C5B8606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 21:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmFwhuPU
Received: by kanga.kvack.org (Postfix)
	id 8905F6B05B1; Sat, 19 Dec 2026 16:47:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 81A1C6B05B2; Sat, 19 Dec 2026 16:47:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F98E6B05B3; Sat, 19 Dec 2026 16:47:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 387406B05B1
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 16:47:39 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A4894A8D30
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:47:38 +0000 (UTC)
X-FDA: 85562069796.13.147D22C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id F199A10000C
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:47:36 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dmFwhuPU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797716857;
	b=aPKj33Won2GfDwPRZIVXayDHEptUTjdXts9c92AgJTbmi/zH0UG6t4XXXaP7W0zUsnLSIK
	11UPzO76Q9KBUM63mbHrnk/0/3jIcbCCqdT5pFYEiIVwddnHITjJiYdM+1/qcpdL+jfJhh
	wSVTwZQZpZb427Mu/I5inaWLvTWiznc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797716857;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3U5Jp4V54MY+gw3G4HiL4n7jU5yVCi919bn25fSwljw=;
	b=6w6Sa9Ob9XCLlZqc25IHUGXjHUwwQasvqcXJOuZk9unVV/S5A9WXCvMQEnnn7iPpRMpIKB
	z+udBJQo70Ni4ec4BlXOqf82KnoXr+d4gpfQtL+Ag/Bo4GJdJco/NlSV5iRzSdngtFh2dx
	FgDMrYAf9NIY48MhdeakeHER3ePQYk4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dmFwhuPU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AD3F444157;
	Sat, 19 Dec 2026 21:47:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7A861F000DD;
	Sat, 19 Dec 2026 21:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716855;
	bh=3U5Jp4V54MY+gw3G4HiL4n7jU5yVCi919bn25fSwljw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dmFwhuPU2GWck1Pcdew8WESA8y4y5f+kLqgsczY476upHROML9BQx3NnroFkFQrh8
	 z6jQXsyDzqKlr+Gixh8OvKJ1dBjrrBmrKUrujVoVt0apMSiJsmnryYZfJL4pwHd8Lu
	 VgC7bSIp1B7gUXUAp/UA2AQmi7S12vLIRyhyAKtVoee5+eA8kdH2FLJsd9eI2aaUzi
	 cyrbrlaA7V362St9duY20iSHaPeWwyJVkYYOFCegbi9cc6rHQT/6OqapHVWZI4+ARh
	 1hyT0d2qgrFhOAUMjCjswWE3tPIFoCNozElt6MYCmutMX7eoya3gr8CdiGBO2jQZl5
	 6aMf+9i9bY0xw==
Message-ID: <sashiko-outbox-279842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org, linux-mm@kvack.org, thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com, fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com, matthew.brost@intel.com, leonro@nvidia.com, logang@deltatee.com, jgg@ziepe.ca, lukas@wunner.de, m.szyprowski@samsung.com, robin.murphy@arm.com
In-Reply-To: <20261218214701.316110-10-stuart.summers@intel.com>
References: <20261218214701.316110-6-stuart.summers@intel.com>
 <20261218214701.316110-10-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 21:47:30 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ctozmoik48tbnym81cj6ez851ewamuqn
X-Rspamd-Queue-Id: F199A10000C
X-HE-Tag: 1797716856-876866
X-HE-Meta: U2FsdGVkX19MDqT+lz0bnDo5uaoV25OK1TRNHvn6HI7So1HH0/EDnkJWG4tMERusH9OI1Uulrp82ivNnaZAP6GTfcCEZugp9B66KlkIo2AUsiH46a651x0+qVqfksPx1Cfsm+XZaGQNZMTwddam+cA/uVSXZWO6D+jWE/gKUSqKEOQvCIvm70JiFRRRaHaQOnnMYxTAsRLGnMYGSDs/i2Q+ikYshwoNQTj7c0rtVrBraZEwgoFenGsYoKylNajohvJJkh5crw+Zmbq3ejrz+swojfyqy81GB/Ivpd4RP0HlrET9MHlBNBXsfFR6HLkUyswlly3iRSMwzlUo0MlNJVmIwjtfUfNQgrQRFi8YQDOqNFMKD+ZpOXGoLOcc61HrEn9yGblq1gkvGa0pNdWIe/n5Q24SodxqEM3XJRSfOCjmtHVVw3FJn7pQvQdHcmsKbxRKLTg+3mdbNy8y2t2V3BueVw6VBFXxEmAVMwxCjt+aRUExBX72MHyhyZ0QWHhVVc31VeoAi+kRiyF1PqDh7M+wdqMX6MI2IDqrnOw0ivnTeytTZjvSORy9YMPBzeNdqKAiHPP2g/9bE0EtLTm2vpBLve83skujGqiMKzH37vFF29Fe7tJAo/IBSepnjTfNoRL0WASCve4pSL0cUeTzFYDZiuGbB/MCBE0Z+rz3kN8SvUTSGcLrw1JBDY1pCo/L0G/FE3aX9+fWgW2ulGxSTq36phdUhy/Q9HVxn+mIwnmFepFc+SN5JmcQ7df4lWVjmnp75IdxwBS4inp9Jw0PCOa5NJWSd8j+4zwx9Mgj9ECW8SVJv+Vhe7smktCC54rlw/VA/Q29qHuM5kMXsOPZYgpBxQI1w2YOSPVkx2aIC41q7riThr3JHwysggMDjPI/lCiuL3qlGTWgw47pg/MV78uwjNwns6ykSINVBIRogJteQ0VAL6115IVzxhnCM87UBuLskn63IBkFQ4t1c6IX
 rRoVPUvE
 kH+B0OEKk3+pVjuVaEgZ5jXyQ2M+Pp+dxeokmu5YCejFT+TmPEhHGY+kGpAL13U5raDV2erRQ38+R7zsvj604RDRLjEkjbScJgr7XuTCp82JcGzyGSOBTVzYdygOvoT/vju8olPFZPucke1egda4qK9n+wf677ekFCTw97+jfF5yVUmrc0AkezBkLr/4vODjBnNP69oDJpj2rlat1+KKi144gvbaSRma0le6GA8E42cHD8+BGxN0QOXmSCeo5G/tQ7JPnBzEkc595jzB0OFQ/CjmXT4lRJxNAzUPLy7eZuuPFspFAdC+Z5nATrlI1DdaHaAgMWpfCMmgN2RG7QASiotjtfKd0OH5CA90+Or6Btgiq92/A/fk+4kwu60l1TK+WFMxE3cH+QJpY98CuPOUdxUB7isV94exK6hM6yBmRRL3a3hzEiH+kV1U0p6miOdHwD/i0LnDAIrjzRA2OWKStLisOxMbFDYiyEXLHrAN98l5+aV0XJ8x4STGV6Ibbl1i+3rJfLNO+CNQDXYWkXHCMsokvVAF9ccWDT4ADXly+4f88M/ro3w7kEk/o0niJAcYDfvq36MRr1tkcH2bivYhNgXjcr4ZwRUAjfCTWLK/jXUp8dyymt1CZhAGkhGQRoLWBDn7Yixs8otr9T0FnonG5PFy7YwHcmthyYpqX+mii63DgwrlM/0+qKuekr0vZcUZKpWfVplOwF3lf5NZzsYUrDH+uSE/VXMXlseTEbLi8tikCw4r8RlOxkg/ndN5lTOl8q0+Kd+HJ1kKs5XUuGuRt+LWNZA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI/P2PDMA: nvgrace-gpu non-BAR regions checked against BAR 0
  bus_end
- [Medium] PCI/P2PDMA: pci_p2pmem_find_many() selects providers
  exceeding DMA mask
- [Low] PCI/P2PDMA: missing Fixes trailer for P2PDMA bus-address DMA
  mask fix
--

commit 032874ea7315e40c2058f4c900a11a3314e9d783
Author: Stuart Summers <stuart.summers@intel.com>

> PCI/P2PDMA: Reject bus addresses beyond the client DMA mask
>
> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
> with no IOVA allocation or dma_capable() check. A client with a DMA mask
> narrower than the provider's BAR bus address is handed an address it cann=
ot
> reach, and silently truncates it.
>
> Return PCI_P2PDMA_MAP_NOT_SUPPORTED if the client can't support the addre=
ss width
> requested.
>
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>

[Severity: Low]
This looks like a bug fix for direct P2PDMA bus-address mappings.  Should
this include:

  Fixes: 977196b8c5b2 ("PCI/P2PDMA: Add PCI p2pmem DMA mappings to adjust t=
he bus offset")

> diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
> index 9e6e22542a922..a6558bbaef739 100644
> --- a/drivers/pci/p2pdma.c
> +++ b/drivers/pci/p2pdma.c
> @@ -286,6 +286,8 @@ int pcim_p2pdma_init(struct pci_dev *pdev)
>  		p2p->mem[i].owner =3D &pdev->dev;
>  		p2p->mem[i].bus_offset =3D
>  			pci_bus_address(pdev, i) - pci_resource_start(pdev, i);
> +		p2p->mem[i].bus_end =3D
> +			pci_resource_end(pdev, i) + p2p->mem[i].bus_offset;
>  	}
>
>  	ret =3D devm_add_action_or_reset(&pdev->dev, pci_p2pdma_release, pdev);

[Severity: Medium]
Does binding bus_end strictly to PCI BAR i break providers that reuse a BAR
provider for non-BAR memory?

nvgrace_get_dmabuf_phys() in drivers/vfio/pci/nvgrace-gpu/main.c reuses
pcim_p2pdma_provider(pdev, 0) for non-BAR GPU memory regions.  When
dma_buf_phys_vec_to_sgt() maps them via PCI_P2PDMA_MAP_BUS_ADDR,
pci_p2pdma_map_type() checks BAR 0's bus_end instead of the exported range.

If the non-BAR region exceeds the client's DMA mask while BAR 0 fits,
truncated bus addresses are still programmed into the client; if BAR 0 sits
above the mask while the non-BAR region fits, a reachable mapping is falsely
rejected.

> @@ -1149,7 +1151,14 @@ enum pci_p2pdma_map_type pci_p2pdma_map_type(struc=
t p2pdma_provider *provider,
>  	rcu_read_unlock();
>
>  	if (type =3D=3D PCI_P2PDMA_MAP_UNKNOWN)
> -		return calc_map_type_and_dist(pdev, client, &dist, true);
> +		type =3D calc_map_type_and_dist(pdev, client, &dist, true);
> +
> +	if (type =3D=3D PCI_P2PDMA_MAP_BUS_ADDR &&
> +	    provider->bus_end > dma_get_mask(dev)) {
> +		pci_dbg(client, "cannot reach P2PDMA bus address %#llx of %s within it=
s DMA mask\n",
> +			provider->bus_end, pci_name(pdev));
> +		return PCI_P2PDMA_MAP_NOT_SUPPORTED;
> +	}
>
>  	return type;
>  }

[Severity: Medium]
Should pci_p2pdma_distance_many() also check the provider's p2pmem BARs
against the client's DMA mask?

pci_p2pdma_distance_many() calls calc_map_type_and_dist() directly, so
pci_p2pmem_find_many() can select a published p2pmem provider whose bus_end
exceeds the client's DMA mask.  Callers like nvmet_p2pmem_ns_add_p2p() then
use it instead of picking another reachable provider or falling back to RAM.

Every subsequent I/O allocated from that provider will fail DMA mapping when
pci_p2pdma_map_type() returns PCI_P2PDMA_MAP_NOT_SUPPORTED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218214701.3161=
10-6-stuart.summers@intel.com?part=3D4

