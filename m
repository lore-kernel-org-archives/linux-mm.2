Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCB1B606A685
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6yHo1db
Received: by kanga.kvack.org (Postfix)
	id CB3AD6B05B0; Wed, 30 Dec 2026 14:59:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C830A6B05B3; Wed, 30 Dec 2026 14:59:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B72156B05B9; Wed, 30 Dec 2026 14:59:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 451A66B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:59:44 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C380D80187
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:59:43 +0000 (UTC)
X-FDA: 85601714646.07.3302902
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 0F72820006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:59:41 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A6yHo1db;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660782;
	b=CILOiuRpfrOpEfP+Bs9NNruXtKh0/nNp9sKujzmCPkSnTIcjfoSKdjzjAqjB/ahdFQx2JW
	EiqR2HroMQuHENO0CBCUnS0YTigbvRrSywe7fxMKoq1rgL9MsU8DG/0caiDepjuUv4jRMZ
	Qav87Gc/wbBmfTHLR/S50Z9jImIeyew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660782;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i4Gw8mY63dPNvcOm2z2ie2Ut4T1DRdpAoWqlRtkpyAQ=;
	b=bFswrPDjDA91Rm3iXRlAYi3/Kcfd2+YOqhwDGY92g91Bhu3Kjt9/mZf1ucyQ0s5wvZPy9E
	TxP0oR40geUKfnZsaaNjWj3xgzKQ+mYIbCk5E7PohsPxuXxES0EYJuND/nCVPlze2qgDsb
	8cxdy9RSrZxY9Q9Ne55PVgQgfSPaTUo=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A6yHo1db;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 32A31413DD;
	Wed, 30 Dec 2026 19:59:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06B501F000DA;
	Wed, 30 Dec 2026 19:59:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660781;
	bh=i4Gw8mY63dPNvcOm2z2ie2Ut4T1DRdpAoWqlRtkpyAQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=A6yHo1dbPGNYqvn8q8kHZBC2/oKf9Sm1iIHJqkzw0SrntI5WRSjVWBr/2xi9AiW3g
	 BLDT1g/eAVzbBSROBcGopy5eruHsIu9PQNm5hMQL99RueSPHhWCFSSCxIajjN7qYCe
	 lXef7BAPwjRya8fBobkqmhp6VwpLIU6aAeTO0t9Lu4mUH1iXbFrXnuc2ZVvKXIE86V
	 vkoVsDOxDrbXSncOWiuDHipWZ/YqMz1STuq+KLmxSkakBEMXz3F+lOLKrySn/5g+5p
	 pgo03lvNvbmaYFpGNQJxd2vb1T9M1yW8Hbkj6M8SqB/D/GLW4yfrYdiEw+t1jBL9ff
	 5P28z2A7e38qg==
Message-ID: <e72d26ce-db55-42ba-876a-b69832661485@kernel.org>
Date: Wed, 30 Dec 2026 20:59:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [External] : Re: [PATCH 0/4] ACPI: prevent memory onlining during
 dock undock
To: Partha Satapathy <partha.satapathy@oracle.com>,
 "Rafael J . Wysocki" <rafael@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: Len Brown <lenb@kernel.org>, Oscar Salvador <osalvador@suse.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@suse.cz>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 "linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>,
 "linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261229063605.3697802-1-partha.satapathy@oracle.com>
 <8efaa3e2-e73a-44a9-a27f-d08128aba088@kernel.org>
 <DS7PR10MB49900CDE3540B09EF55FDE9BE020A@DS7PR10MB4990.namprd10.prod.outlook.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <DS7PR10MB49900CDE3540B09EF55FDE9BE020A@DS7PR10MB4990.namprd10.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: yd74tuwgadb8wciyt7kndxo7yddm78sn
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0F72820006
X-Rspamd-Server: rspam07
X-HE-Tag: 1798660781-269376
X-HE-Meta: U2FsdGVkX1+5MoZ9Hnz7m0kLPBU5dz1CTlSBLseCVCTK2iz36f2JeAeqfKq6bGWMMrUki0BEVlIPS19YS5vnCFHSsLReKn9413OGDmM/UcpPROcljCUhnSs6KJFCyQOpd92K+NA2Fgq9MFLMNpvPlaXyJwpbopvDGGcfY9JD5t/iFUSvYgHfottEbAnkVSp5bulO+eJhCD0cisKDduDIz8sYEJx1BkGx0tiq9yrDG1lhl+bw/dNeQTlhajtV2HRPlm+YkYz4lWLpLDjZvzCM2ZTsFzTyfF096C0lGq50UGl2BIkN6uH/CpT3vWksxUa2n79fYmmY1wFzmhluQg3z4lCL6KJQdNtRYhHMphARUGQjR8nRRc3n8XMM8d7eH7SL2Akf9+IBfrmsEwtRD1vbzMWvTea4wopJrtR198gAxea8fwpUcbEgJh6RnMnHNIX/RCYlej5bH0L8sJjJEEgZ8kbeAy3rQZA/JatrGQKY+fOCyQvOI7m+RODm1zf/T9kdKRzbaB7+IyYjiz4g319gRjMiTxbQJbI5PMHJfPaz0YHxlvNPzsvVMgtpydkwVb3rc4F91AWEHOnAtqsORcu275leCAgViUDpJZOKWmHyJlA6hKDPOTv75hvFUARSiZqBxGpPT7yoIcWa+jF/BxQYRUs2xTnFp67kC935a/g3getJ7QffISgn+8XqhgL4E4CRMKhddsqwfLimyyx8NkMmp29BoTIMG5azE2uEeIAm5sOtdg8qQ7rEBjmBISZfsakM5VIBlcmCN69HxUt2r5Li2sw4e0Pr/0cSVVT2uhSxWNVD9A4JUCt3QtfMxfNkKjTFpXM9ivGjmc2VZ8UaSXawQIgusXk4dKeYcXcGRA3YHZBqvf8fluNxmP6YufckCwwDFzw4+NxjJ7SBbtF0UAWpbPr7S/YQXBUVjElaIUA47AvC651QJ5xll/ciyaY16HoSO5kgjLAr9urePgfufAc
 0qI/kVuV
 lWTO1jcMWOH7lAdD6S3AoBCaxzZaXX+KspG/4ApN2OhMutixM+CSd+hezlZibqZaV1zEt5LVdYd23fOcRN7Lj1DkdNSHwykbG/y9BbVDiskfIee3CWuG9CLV7LieyLwzxLXC5Fy4kRYAMb3dUxeHlbNd+M/0P1cuW5ev6q/688cPlzKCfNgFEbubUoqxD3WgaWQcP6hGUxG5CqLDxc9blLrbHLWfMgWU2AwNZ87LQoipAQ6ko9CvWJ5rxDhBeeAnrFeMtvuAoBAaKeF4OulTTLmO+3jnF1A5pAiuJY5rkkFH0j+qHGBs7nc79KXGiHXfbcvcZ5uwcKO6dtE2RrdX7VNZEAsR3LjfOFVNnipJGS0O1Gqtq12R6ARLOag9HxOH6sbxLadd8ei/FC49dgEfnd53iaKPoRSo6tBcNQz0QxbpXlZKRqKveHixUdLCNxzXAEdtfVusek7thQmdxYtTbZNiWsz0yy8A9Au8N8chkMxJDl02IsZ24Mms04oSfxFjUYoq7fvUeFLibW/u1sxY9vJZavg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 12:38, Partha Satapathy wrote:
> Oracle Confidential
> 
> 
> Hi David,

Hi,

> 
> Thanks for the question.
> 
> This was reproduced with a synthetic QEMU/ACPI test fixture. I do not
> currently have evidence of shipping hardware that implements a notebook
> dock containing a DIMM, or otherwise makes an ACPI memory-hotplug device
> a dock-dependent device.

Having a DIMM be part of a dock would be horribly broken hardware we wouldn't be
willing to entertain.

If there is no sane use case, not even real hardware, why should this deserve
any reviewer+maintainer time?

-- 
Cheers,

David

