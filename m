Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92F7D606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzSsMZIU
Received: by kanga.kvack.org (Postfix)
	id 4BAB66B05BA; Tue, 15 Dec 2026 05:48:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 490786B05BB; Tue, 15 Dec 2026 05:48:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A7466B05BC; Tue, 15 Dec 2026 05:48:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0806C6B05BA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:48:21 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8824D160E87
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:48:21 +0000 (UTC)
X-FDA: 85545893202.25.0E4F93D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id B0D3D140003
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:48:19 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BzSsMZIU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797331699;
	b=1XKFFDA55nY07620RWK2ILuXtEprUWFat0ortaAsrFAzZCZe+UCDN2rCGprxGoKa1QtcPn
	EiSfXBdDIvb5TNwZ04MjWkLeZeF9sQr8Vym9AELO01IXtAFE1gOdFQspS8QaaA7hP4qcOf
	iIIpHncPMu5gjp9ELmy2NF5lQt+jtfo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797331699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IL/+ewZ/TIGpINiIt9KGMU+XIHPCMgvkmvV2o3h9H50=;
	b=fKfWY+BdjdqachAOIK5VlfLLvrH7kJ2OlgDKJYyNEqiChnn3V+WnMUEjoY3/UyHCIoXD9s
	91HJaut6T1eCpgAivYxTm4Uy3p/bf+W0UueVLaeEY02jV+tpLUt9ty/1z+hmIP+Rt+pnOf
	Ins8dF81xgEojC1n+60qOTrA3Z5URsw=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BzSsMZIU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA1F243808;
	Tue, 15 Dec 2026 10:48:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40AB61F00936;
	Tue, 15 Dec 2026 10:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331698;
	bh=IL/+ewZ/TIGpINiIt9KGMU+XIHPCMgvkmvV2o3h9H50=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BzSsMZIULYYJrExX7sahO9UE386f1C3bPH6/w++9caE2/4t6HtW+32/LxnJIugGZs
	 f2/dgy4r4xrdmw+lesyornGqhEzX62SlmvIFfjGzglEVnNksgjmi1Gbdl8t7BuvMFW
	 4Rhng8Mzzhf45XEt6rhASjC//aEr/3n+JTOrRUoRWYeAo6q7dCerEqGExYrOz78Fap
	 l7bJXwOmSHnJrozhAKrqpSANYhM2toWvyk2jb7WIT/TP9F96miH02Nsmz2yy7CIp+5
	 fvJCQgz0ncuJ5rSAKANRO38bidHkaDATPmpDiDzFhAiC1bOWlHMMTTkixwKaTU8Itt
	 QO/G0lKdNfmgg==
Message-ID: <a63f397a-7b42-4273-8e18-76afaf7b2b01@kernel.org>
Date: Tue, 15 Dec 2026 11:48:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/gup: recheck i_size under the folio lock in
 memfd_pin_folios()
To: Samiullah Khawaja <skhawaja@google.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Gerd Hoffmann <kraxel@redhat.com>, Dave Airlie <airlied@redhat.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261214222854.2845225-1-skhawaja@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261214222854.2845225-1-skhawaja@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 3p5qkorz5dhb3ejk5e4jpidmu817ije5
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B0D3D140003
X-Rspamd-Server: rspam07
X-HE-Tag: 1797331699-719951
X-HE-Meta: U2FsdGVkX1+3PfrHwht52EnS7CzJjHA5tPPATyl4MvMuUWXUbd8dyVcZR7+c+0u0AbTMXF+tqYrzblrzC4UIdqaRbRv/Ffsld9lo/gVr6LcEucBfKk9PN0F/bdIcu+OyzzOeiz18boy/QnzEPdXALK0rG8NZUOYEWKUqqHtrYln0pjOe3dqh7H4+Y8ClHEKE7Xln84jW9p/gfBk1WCXZk0CSxc41cmjvjEfx4DK0eirbSFTRehkK/sTNZXdmkzsnXbGZH4vgRHay6xfKOD0PEfC2x4K2HrLM7yb+11w43B+sPg/GpnYxgAfxPvNwPUWcDLEr99MC70v7y/wFfYrvf4af9qXGcYUWPWhIzvf9iJcqPrpKSxNF8VuPeM8svSRABGMTK3Xq5A0usvFrnLrkycUpZxPYZNKG42O71oVc458P6hLLHAg99btOuMIbvqgdZNSBGXGl2vZuQtBm6hisuuPvdBiPcNQ2JrLxe/pqZLwQcp5bQZIdfhlpxKaqqb2VARwJC0We4o3MQW78bn9buKo714fG8zrZpcDXKoqn/rV55FjU3pk1Om2Oki8G89ihiodQPzqRYXCllulYo0BnN/RTlbV7irK3XmoxlkbEHCDwf0+6XI86lRDSJ5YNigLMWX4ga7x4msyQ5EqspPrZN2Oq/eSsPloKEEFmoDMk83zsBzedY5EcTAfZccPcu0zxZOMFr3g0xKCfbDdujajlEidPnBPS7qoOpQWha9AQ/7fQPDrFRhyC6sdErdpk7p2FcObgpxxDTdwsze8P4NuW7hZ88vs5lpKrpKc6i3W8CSmTMyxT754GJoZXiWEffAj1fDWKnDWlBT7kr4YBsmlCqitJwm2XIQD3KHDFfdJOmLGTjOh1Oklr94xz7GKTPi3L8zKco3vqLpeVZFN1sX57TIhYo8IqGQzS3onOyLf5oYD8UlnCao2zDkIr55KtxeaDJ73ncMcokzOG4Z+1Ds5
 sc0+Si2r
 k4qHMYG2TyxE9jgI5szShS4KzaHXoDFv0gtfQcP92WqcXjgCrAml51hIz5ApQyQ03TMIQrAyV75zQWkUFbUzDhKYQdM01RHwOw4AmKPH3ciiBJEdK3ezWNbDzkucQTYavhs9vxJSySj17262hxWEGxFv5gEWjKrrH940XypoPIYJ7NUrclMjBTotU6LlncQQgC32ph4Jrpx3OZ6yZqKsiskaQKo4922CnWrI+Gf8iBXsoJdEfN+qFpnSWmELLanD/3rvUewZo/WDSTVk3EzK9Tt3HPU1ifWqPZe0ZZZar2rVuEdam5fMnlaFRPnYbifvy6Qb3WoqivQRbFDzoTw0kpU5z0+YoerA/XQ2jFL3jvLpcIUeG6SFmKw4qJIi8CsgDIx4HYisoj5I5uDjO1Sph4ngl3poZoqud9t/EGWLMHZ1bR9k9fqjTVs19QsW79J8dI5V1/wZgmqQUBYDUKUVkgHOezmWv0rrLCo2H3arfk5H8aVE8qezKIZsIjiCWBIUZ1cEqkpBrN1BEt8rDkc5r3QXbVeOjOENLFx6lAAUKIZJQPMNntQboj1vpUg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 23:28, Samiullah Khawaja wrote:
> memfd_pin_folios() checks the requested range against i_size once at
> entry and then walks the page cache without looking at i_size again. If
> the memfd is truncated and the same range is filled again with
> fallocate(FALLOC_FL_KEEP_SIZE) while the pin is in progress, the lookup
> finds folios past EOF and pins them.
> 
> Check the folio position against i_size under the folio lock, next to
> the folio->mapping recheck, and fail the pin if the folio is past EOF.
> 
> Tested with a reproducer that truncates the tail of a memfd and fills it
> again with fallocate(FALLOC_FL_KEEP_SIZE) while IOMMU_IOAS_MAP_FILE maps
> it into an iommufd mock domain. Without this patch 121 of 2000 maps
> pinned folios past EOF, with it none did. The iommufd selftests show no
> change.

Why do we care? it's such an obscure scenario, and if no reasonable workload
triggers this we can just ignore it.

-- 
Cheers,

David

