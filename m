Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E065E606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdLKfaen
Received: by kanga.kvack.org (Postfix)
	id 862C66B0676; Thu, 17 Dec 2026 16:59:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7ECC36B0679; Thu, 17 Dec 2026 16:59:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 702CE6B067A; Thu, 17 Dec 2026 16:59:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 074C86B0676
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:58:59 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id F069E1203BD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:58:58 +0000 (UTC)
X-FDA: 85554840756.29.471278E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 596854000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:58:57 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SdLKfaen;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797544737;
	b=gRZnVnMaqCdaHrzC+F5Eb6t3Dw0+ib+qXYkzy49zGbKezei9B9kurd4W7oCcTS54q3a6Lo
	J89GcXmvkwvM6LBpVmgqJq0CzcYkUoqjPuoiZj7KFtymtb1cA2VinEogYmcSKlEZ/FTtxB
	Jw+oz7kUDGbz9U3vkP7fitOWHQSSsiQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797544737;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HVrryV26H+uYBYs+KJ5BOWj/J84EZ1C1Gp8fsr8kyP0=;
	b=o75q163Qzhwx9OgqswiuZP24m3RhCTUBm38MTBaubhjxC/vuEf9cKAiP4BljPBubJQuuyc
	qwcDHxEbbbrFnjysqrSP9B+TdxrXfMkSq+aoE1sU+ktH3w03YhBf0Zlf1AR8W+bCTzhoqR
	Asok7LzIBDsQYJd1qeQFuRnB6CsRpBY=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SdLKfaen;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E81B261103;
	Thu, 17 Dec 2026 21:58:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30CBE1F000DA;
	Thu, 17 Dec 2026 21:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797544736;
	bh=HVrryV26H+uYBYs+KJ5BOWj/J84EZ1C1Gp8fsr8kyP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SdLKfaenC9DPtXWaeb/1UWo7Byh3F0NBB7nF+EtgC9gDeHWkPoNR0YEdC/nfFZOPL
	 8UgmSGO38wf2nbXsg6TUDlFpGlUdirW6yYItotzHklERbufvevPyvFmT5Eplg4S92A
	 OJEjsd7WkwxGjSiLAuE/gUR2wbO1rwEWhyXNkcU6ssRLFzrGc5pKgCjgDOEiTa3V8K
	 zH2SHp6DpfwFEeryN8pMyYEHuFUP40/wosrU2mLbJrfi5NTc2a6ByxpTo3t1iin2AN
	 UAb7Y49tgXvFZoNPLaLD/tOBPgZbgK4zzPC2QGFh/P3EAld+BDEWmQgsfT8ddNy1Ve
	 2K6aUZbF0AV8A==
Message-ID: <sashiko-outbox-276300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org, linux-mm@kvack.org, thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com, fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com, matthew.brost@intel.com
In-Reply-To: <20261216215837.89235-8-stuart.summers@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-8-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:58:55 +0000
X-Stat-Signature: fbsy9qqtz85zae5xn45e6cad9eu9d9pi
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 596854000D
X-Rspamd-Server: rspam07
X-HE-Tag: 1797544737-485993
X-HE-Meta: U2FsdGVkX18f47jODas5B8s60f+gYIEEBgppKwNtbuo/tqElWD2V6/WRMbI8BRp0+E/mLusTn77i5g6wBQz4wTCiycGfyaxvX1lK8P0DYZYq5rwV1UhWMpLenuaSPW38UoRMFQZDdML94cqEmdmSk/ATv92GdhZYwLwAypCGhYZJrWEp14ToIjQylttXyZRkoQh1jtF0J6Hj2yPlQ4xUlrEFjuBi69BCfSaSWkTjkWLkSOr/AKdKeMKnMZ1FxvYa8AWyZ/aPoFQ/hNJN9abxYu/WKCNbjvB5VX57cyY0EKScUtwgcFmFpVSgKURhXjjInEgB0QprELbpGPxLAofh9+aboiLURk0rFP588Vs2w73G97Zb2vJ321UeZOjiZw242as/Zf3E4JasSiPGh62DVdqyUfLIUwpxvuhL14CJeOrFfulmqUexxqUIFj7rngplx1Gbc7nzSVNIWLRyYiejcvPXXf/utcRu++de8pEuJKbh3nTCpJZtJPdwcyNE5xDlyByODPRvhKt+Kefez8E246BPZ+eFLQDNgZOJl41CAueCEu5BDMqkMXWE/Zvb98w5phn0dHi6m2iSr8kBUCJHXXEAK6k8QcZV8cWSxa/DFxnA73PVXh3jIod4out4V8QxUTLHCp2ugzlXPb8Y/DQJGUiODgiqMro2JNUVwy42zhehNSCI9T/6c4rxLrmwdnnphRfXjpJSxwe1OaqBiAy65Xi91VKsFQneLil7jufWrWwmNop5+Bp3KNIPTo2pNIE52kVTrfBZLTMEkecRTy3gZP7PArKAoDPW4xFBTKFHVjd1MiLROHh6e2ADLEp+vI6Hb062UdrcouSNwf4Lh5LLR6uKhtPLsgQ1mWtQbxUH6JNmgAd3iTDFMeFv0M/XnMBDT2ihQHPIOlvgObhynSzNj10O8Q5PrYOPTbhXYOrkD1Nt7GCQ27NESJX5SZWfvE3nhKiTRzhXAJu3SQ9Jh8U
 aEEmVXeX
 GfS66BF1VHpNd07VJGJJp8LuZ0CH1/im+g89G4w95UUItnkrvtXoD/iVrVs1h8OQ5sDou4nim0mtzkHDjXIE8Qkb3ndZb8tJRzIi7HmGwLe186cunRPNyUs5SuEohw/APO5m9up41tbHyLxTZP4DU9hPdgQf4fuKnq0/dMfxtzM+DfWqixn+bEFgn0waNV7X0x5g/Egv9opFKZkycZICqc/NOC/Yuzyj3ArHTDjEYABcuuPbTpdsswlCWyuL1blIQFgm/2THEZhlRX6lzdHuwbZsjn5BXxMxEg/PdA70ULcaeu61DYO4hOGczgAyd99llUZSC/2CDVGI0mmI2xla3JHT0GvKPukZaKhlZX32exLSYspQ4gv2MuXYOHGQOAk341rfQBNq0xINCleSb3lp398CAIuIUmQUtEX6jzX1CpZycOmXAP/6k5g4BEhTS8NxZqB+sxwfamUIKjZl9usf4bOzXfLjPf3OcTgciO/6L+bamMhsGjzH3MmAecpOomFgrjmSOSTQyHJ4cc1zC4sYtlITdgjpW16p2d2Zwsjhwb+FLaP1eFdjnDOyuEnG1euDJrboWwUszsQiMwBy/7mrXoVupRbdxT+tHYvGFHx4DCO/3UFzmiRTHmp+SHyMI01PqXI1Ohp9/2vQtcgmMJzi4I1taB/lb3iZr6hoVfIC3pUihyqZaEOW4n2jLLvgRMFGzals+hDAnC3YSt1bwSaHgcgb/FTgGfBIlITWP6DtnaH4G3YnV5G7shwZLwaphfKkfbQwlDYPwmti4/Gg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] PCI/P2PDMA: pci_p2pdma_bus_addr_map() falsely applies host
  bus_dma_limit
- [Medium] iommu/dma: mid-loop bus-addr failure corrupts unvisited sg
  entries
--

commit a9e3703a1a795cf5a23a4dda05303c166cd8126e
Author: Stuart Summers <stuart.summers@intel.com>

PCI/P2PDMA: Reject bus addresses beyond the client DMA mask

This commit updates pci_p2pdma_bus_addr_map() to check the resulting bus
address against the client device's DMA mask and bus_dma_limit, returning
DMA_MAPPING_ERROR when out of range, and updates all callers to handle the
error.

> diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
> index 78742aeba932d..aef0020173c5e 100644
> --- a/drivers/iommu/dma-iommu.c
> +++ b/drivers/iommu/dma-iommu.c
> @@ -1458,17 +1458,27 @@ int iommu_dma_map_sg(struct device *dev, struct s=
catterlist *sg, int nents,
>  			break;
>  		case PCI_P2PDMA_MAP_NONE:
>  			break;
> -		case PCI_P2PDMA_MAP_BUS_ADDR:
> +		case PCI_P2PDMA_MAP_BUS_ADDR: {
> +			dma_addr_t bus_addr;
> +
> +			bus_addr =3D pci_p2pdma_bus_addr_map(p2pdma_state.mem,
> +							   dev, sg_phys(s),
> +							   s->length);
> +			if (bus_addr =3D=3D DMA_MAPPING_ERROR) {
> +				ret =3D -EREMOTEIO;
> +				goto out_restore_sg;
> +			}

[Severity: Medium]
Can jumping to out_restore_sg here corrupt unvisited scatterlist entries?

out_restore_sg calls __invalidate_sg(sg, nents) over all nents entries
rather than only the i entries already processed.  Because
iommu_dma_unmap_sg() does not clear sg_dma_address() or sg_dma_len(), a
reused sg_table can still hold stale values in entries i and above.

__invalidate_sg() then adds the stale sg_dma_address(s) to s->offset and
overwrites s->length with the stale sg_dma_len(s), corrupting those entries
for subsequent use.  Restoring only the first i entries would avoid touching
unvisited entries.

[ ... ]

> diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
> index 873de20a22475..942674d9c0582 100644
> --- a/include/linux/pci-p2pdma.h
> +++ b/include/linux/pci-p2pdma.h
> @@ -202,14 +202,29 @@ pci_p2pdma_state(struct pci_p2pdma_map_state *state=
, struct device *dev,

[ ... ]

>  static inline dma_addr_t
> -pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, phys_addr_t pa=
ddr)
> +pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, struct device =
*dev,
> +			phys_addr_t paddr, size_t size)
>  {
> -	return paddr + provider->bus_offset;
> +	dma_addr_t addr =3D paddr + provider->bus_offset;
> +
> +	if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
> +					   dev->bus_dma_limit))
> +		return DMA_MAPPING_ERROR;
> +
> +	return addr;
>  }

[Severity: High]
Should pci_p2pdma_bus_addr_map() check only dma_get_mask(dev) and not
dev->bus_dma_limit?

PCI_P2PDMA_MAP_BUS_ADDR is only selected when client and provider share an
upstream PCIe switch without ACS redirection, so the transactions stay local
to the switch and never cross the host bridge.  dev->bus_dma_limit reflects
the upstream host-bridge inbound RAM window, not the endpoint's own mask.

On 64-bit platforms where 64-bit PCIe BAR bus addresses lie above the
host-bridge dma-ranges limit (for example, ARM Juno places 64-bit BARs at
0x40_0000_0000 while dma-ranges caps bus_dma_limit at 0x9_ffff_ffff), this
check falsely rejects valid switch-local P2PDMA with DMA_MAPPING_ERROR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216215837.8923=
5-5-stuart.summers@intel.com?part=3D3

