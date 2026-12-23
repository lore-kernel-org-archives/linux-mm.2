Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9DBF606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 01:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB64obGZ
Received: by kanga.kvack.org (Postfix)
	id 77B9F6B05B4; Tue, 22 Dec 2026 20:16:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 72CCF6B05B5; Tue, 22 Dec 2026 20:16:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 642C56B05B6; Tue, 22 Dec 2026 20:16:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 40F4A6B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:16:40 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BBEA91A0518
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:16:39 +0000 (UTC)
X-FDA: 85573482918.05.8BDB3EB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 28D5180004
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:16:37 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nB64obGZ;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797988598;
	b=EebIjXoTg7tZkfmDmhyueKZwODEFkUYIiKwsZ4dkzYlPu+67q3L3FmuPPXSeKAJEIt8Bbw
	fdtIrJRYPhwIlvutNFryYRozj3yOajDuGfgkf7Mu81Bxz7Hk4NjcApVmX/gXO1QshjZmb/
	E8/p2mShe1PHm1PS5M7rCvYzboivg8g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797988598;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ozMYr0mwXKbfEul113ltWP81tDY2qoFsUyczc9exE58=;
	b=MWxHwudGSf0yiP9bauYGjndNnqjTVOq30Ar7lZ8NcC1+d8d4vTyyKGVopopukHqEtDWpME
	BTITR08DjWo9YxkBeJRR/CcCe7bpYW4yJlnFe3n4ld1S6fTRdVb1lGhwPVkHBFv08ucl+h
	m9oRV6/E2Um9wD5Gq3xNlzIbrUGPdmI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nB64obGZ;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9431760D1D;
	Wed, 23 Dec 2026 01:16:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 244711F000D9;
	Wed, 23 Dec 2026 01:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988597;
	bh=ozMYr0mwXKbfEul113ltWP81tDY2qoFsUyczc9exE58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nB64obGZ/m4h/66hLFBBhr/qx6twetABPYEeHT3V4grQ/nFuqkVAPlU6TFe4Nbgzs
	 ++ElqOjsFqrpMltCB8BgLOtEMLyfOUW69ZAuijStUo1RRRgRqsQXzX/p7bJPOdm2a1
	 dba32Z6ujpbGaemx3aevk/QTmMeKUadpMT9xVGBI2BpPoBiMgdguDKw5/n+byuQo9B
	 xE4U+Kryhqoi8yECeTOPeAG9lKvLSVhn33+sT5GsxpOrG78J6Yecz4TCTcSn58BIpU
	 O2zNMbQ11wxVG5u45aiUdZxqiJAzpYjtTa6ErgrkHxfwjbo4nH9g5IJtqTdQY8syWo
	 C17f0E4ip2JEw==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2] mm/damon/core: apply non-addr/target core filters to node eligibility
Date: Tue, 22 Dec 2026 17:16:29 -0800
Message-ID: <20261223011630.30712-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223003406.99366-1-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 28D5180004
X-Rspam-User:
X-Stat-Signature: nfrhakmjhkayfhsyuzagknky7955dh7p
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797988597-62895
X-HE-Meta: U2FsdGVkX1+Z5BZRQRe7KbOlSb5ohRH4A2+9CoKS8ZxfZbuXBzMKVwDPZNGKVw7NwsNS0a0wKaimq++JKSc1PRkUu4RuTeGweU1exHWVMMpt6I0EcW694tnJBypoEXz1gvcrwlgDjE8oAdDvv8gsgfOhMnXCeY8w3uZ+S8SkG0bJQkNeneSxoFojU6b4yAAoWyuRk7KIOw3KsS5Z7o7Z1Ud+RnbPWbGnQEy+aTRNqYioS/rdDM2Ob86HwY8qP8qitXJsrKKJf2yxYL0hxro7zMGUtCBT/s6TXplmPGGVENtQkQpG8OTBK2tqFpZ1S60PLPCgTi7gnArEManBP3GtECUqNFx4gcwZbmcRBxc8AOUwugh48iFRLrdwIwZE0XKn2HqpCtP/oRdQSedBzH6HgTR9Q9grZ2Szg8A9A2GDdBTPILbJ51zB1te0j0VACYH3MOE0nQCwdwtkJ1uNZxvDfp/bgCYfGkeJaS2q74M8KxdCqbElZ6AadcEMSo3/mjoO6PDH2I0qo2tVNR38tQrzt8kNu0+BR0ufxd39R9ka/enuFCzhZt+G/cl5FAlDF8b9LhV05OESXWbpxZS2U3K11aHV84HyJIZvG4x84fYu+K1fn/bJFAPOllqUYh2E+wAzmGHcmWYaIk4+EdVx6XsaBG5xVy12Pa80lIdVLJBwKiRIWUH2fgUdtDEkq2rfIovxyZAwUUvty6V7oTpR68wYstuROcZoriSXUlaY+0X772zStU/dLh8rRFo9MsV7MTNHTt5NZIPMbON576++ST8xtroQNeZr/2TlHHS1+QC/8l62E0GgLHZaZpEHStNBz9VwReS/RVNSMaQL2pZiGmeAGFuxMl5dOK65VEERxenvT2qXLlr98IBKmQw7ZWDBOaCGRBkh/3748mbAdZZnTTx6M8zVoafMmSFCunJ3BB1eBfr0QTd54ojgN92rASPc058lDb4Zg0Yp79c9mWrdUO8
 QfCen42S
 XYnH7G49pfjg/Kn4zuwbAyjd9fkFmLaHXZK6HDoLN9/pXN8ES4JR1RPyEP1FmPUz88L+B2XB1i7iYAjqxw2W5Br9cdd62rTpW/KY7gpcpK9r5op31uDUFvMCRtucHobmDh8h+OVllM2m8AGsbVnSuc9/YFbbZuN4SJK0HPhvT5+BkF9WijuZoCTnKvHQI+XIyJ4hmxh+yDqlxCiQ8qoQrZqnV4ID6XdJL+jLirMWfD8cV9ZZdk2fEPoTkoDFeDr4LWBTw9b1VkTWDOXlwQCFDGcpCGnfLBBVygh11E91ObWpwHiS4hhg8xUOvSlJo0mqf6moJtOsVPt308wXX03JQrcG5I5q7uFR9IUv1uILofoEiNmiJ9GAorT4wTXO0xdNIMcJ5d+l8zfoimGJb657muFNAHIaRMci/3tbFm2DL94zFZGTymTZZfENUQT8s1foG2P4kV/OrawKKZxyUJSYxFd9tO9hIBpPk6cYfdpVhtf10CkyoG+FwqaiIblmYJnF7vfyqqPc/duJle7Gp0+LtcxKZDw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 16:34:06 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

[...]
> Thanks, SJ. I'll keep the eligibility patch focused, move the
> arithmetic and KUnit changes into separate patches, explain why
> eligibility skips those filters, and shorten the documentation.

Thank you for accepting my humblee suggestions, Ravi.  Looking forward to the
next version!


Thanks,
SJ

[...]

