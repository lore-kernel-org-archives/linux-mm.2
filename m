Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5AAE0606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyakO0MW
Received: by kanga.kvack.org (Postfix)
	id 2BAAA6B05B2; Sun, 29 Nov 2026 05:05:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26BAB6B05B3; Sun, 29 Nov 2026 05:05:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 182336B05B4; Sun, 29 Nov 2026 05:05:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E6F0D6B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:05:14 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 369AE405B8
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:05:14 +0000 (UTC)
X-FDA: 85487723748.22.D9FE32B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 8D8162000F
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:05:12 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kyakO0MW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795946712;
	b=uKt9QbbBn5H0/rwIGMzXt0+vmkuykWsSv+/rOZpKBRASqBdUMHeiDfRUGGJB1Mk6Qtjs7h
	4tIrwqMXShttZRrN25C0+qxMuYsPUDF/ORAPjYS/6JN3wVG7vAlBOLxyGwYF4Dmw9U/KHx
	Payt51D5cec82/UjHiA8sQCnYBuSXCI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795946712;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mr64Z7Wp/UoWUrgIkf7o1iAuwzY2dg578uAAP0ejKuI=;
	b=J2gsjDeXAIqFRBrPR/hsuD8bt6OYKzlitbjuWduN/MC5N2DA/fiL+ZC5vrITYHq20BIy18
	VwYorZWIlfxnGZl3hPQvcIJUcRnDsh3fFgkX542PHXgrO26/1bq/40rCZVZ5np6OxyTZLu
	qn7kA7QmM7SMtDxOJdYvnIGeh0GbiFw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kyakO0MW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 14B2861137;
	Sun, 29 Nov 2026 10:05:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC34F1F00896;
	Sun, 29 Nov 2026 10:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946711;
	bh=Mr64Z7Wp/UoWUrgIkf7o1iAuwzY2dg578uAAP0ejKuI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kyakO0MW9FQa0Lg2MvF3LD5WSeu1lA+LenfZolb6E18+9XNtbA18GV3hJFtXJDI3f
	 Zj6rLM0eHfl5Vch+Vvp+Y2jqHCeZe5Jg1K/znMJTu4rG8Mxeez+ZeioTCgJeO6p1Uh
	 YPG4Tu9nE50Ia4hvQv7ZuQCoRWmbxesmQnDcrYxU3G5j85YmotfSr+JgN7febQWxVn
	 P9ZxyNifaiQeFp+34gv/bC+EsjrXCYzIVWSDpW7OQYJWdwdTjc1Lk+amerUMc8dHVN
	 Xo+VHZsIN+Gx60FUAltWYRobQjdPO7Ll0gtDGDYQRDNYKDgRMHy17Lan1+ske2emAy
	 YCup7Bai9dC1g==
Date: Sun, 29 Nov 2026 12:05:04 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Alexander Graf <graf@amazon.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Matlack <dmatlack@google.com>,
	Bjorn Helgaas <bhelgaas@google.com>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org
Subject: Re: [PATCH 6/6] kho: don't reference subtree blobs as FDTs
Message-ID: <awv40OGAMkYtlFdZ@kernel.org>
References: <20261127122536.3708770-1-pratyush@kernel.org>
 <20261127122536.3708770-7-pratyush@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122536.3708770-7-pratyush@kernel.org>
X-Stat-Signature: qim354gftqhgtcybwtdr1gspfdt9wp64
X-Rspamd-Queue-Id: 8D8162000F
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1795946712-614388
X-HE-Meta: U2FsdGVkX1/z6A40gCEIe0Q/fNmRLM+WkkwGnHhZahPX/FY8xaJx8UFbav2vQL/bXYtQcVOZgB+Se4Mm6k2NYfHs6N5xSvZ4WnyuZnnHYfOrxp+3NNiYHTTINZzjKmszTuDcJfubM5qYRIwIvrBWKzNExhWudTZ1l/iRCNCl/HejoN1/dNDN1j6u+no/4PMKJZNH1etrtavTqJ9RaDqxAyEdS1OZKg7zUj6rt+7oRNN1+6JCANCQncztEr1AdOSG3fLz53O7mtnDmNTInwnIbWV1xmfsNV1unyEVhzGxiw0xmow30TRQaTFe/vJOPfyXhq/fo0eHV8JAbwnFrPO8TkHL7OvjColnbHM4iQozc3BLrxaJ0/Ta9zgmEX/IXRGzbRcTsiph6Ncn6z2S3jPVVdwAW8aUx7DpY9gEJHC+64kbOh6gk/7P2mM1IotB7hLM73V8T4wkYsIzSOK/ir7C7UHAICQrxVBv/V17F/VJuQlvihPGw7Z9Ji/5+zU3uB+F+VZOTuZycB2mtGgZCi9gzUK+QSQj+b1aujC7qMuzMEIS8CC3k7T9haqqd/zMJAFbkDO4wjRoIgxiy9jqyO+uGg9fp1XjkPRZxAoZ9XSub6gWplIV/2D8suiunDNr2Ma30tjqVvP7Y+RvUWqrkNr4KbeSwJ7oWxfS2MteO+vbHwbT7zMRisfP1yBAufQcbtHoTjaUledPE9+w4SaJgBhDJ4ipYdPCwdn6BL64xeSbN9OAVQE5gHw9vSeJXGoB7inKZ5TmRZJk+IvCIK+Gj1cKOz2CDpD9d2es3I1DCevtHDT76Dzu4Mp7v2er5b9xSXGej9HRMrdTyZKFSvWcu7XxF4y2PQjbyJOvuSmFszPR1516sUnUYnaIk8oLvULrWYkJJUpoScVtfSP44x9pD66IjrxKBbfasowOUxsIp9il7iob6+i8l4oHcKuWXWTJqaOFhLieHdN7vvnEQ/tREbD
 KzWiTwBc
 Z078a4xlR6jJ0bpfoTzWeLAqjGaKj36tJKYICOEKa6MI1XrXRU/LqbcC15OwdbB78KzvKprVhjxw6xABrIo5SL0cIzfefLOedCUg49TBK9VzabT7iTH0nX6qZykxANDB43BSMf/Q1XXmUnyfVCSwq0UFZDHl42WeN2vEwN0LFDXVgOB6BBd6L6hg8zgK+qKghddPa9DKDUSPtCZFdpa6+MQ928kMn86EYtzumm2bwgrHS7SyVL8T6+qizdUSQQoxXCrG0n3qHWPlI8z+AkbcAdJlMAKG0+8n2TVw2GB5k0I2K40A14XJ6XS61dCufdhfPrjIpGCmwH65a2m+xNeM59w3QUuC9bpxjCHv/KkBKxYUeOhW44s5Or/WU2kzYX83yOfkfYV17ezRhEyuaLC1s/tRaqV6v2PM7zMOq9H4QhWPh30860ClIaoAxB/N13Hoof5VkXr55yUTYWTgxaszy8YzD/UDBHLjz/ie702eKppPLnKoR6E/D8Pd1KnWcQptaLRiK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 12:25:32PM +0000, Pratyush Yadav wrote:
> From: "Pratyush Yadav (Google)" <pratyush@kernel.org>
> 
> KHO started out with using FDT for all subtrees. This is why debugfs
> used "sub_fdts" as the directory name and in the code. Since then, KHO
> subtrees started also using raw C structs for serialization. Commit
> 4916ae386760 ("kho: rename fdt parameter to blob in
> kho_add/remove_subtree()") updated some of the code to match this
> reality.
> 
> Still, references to sub FDTs were left around. The data structure to
> track the blobs is still called fdt_debugfs, the list of blobs is called
> "fdt_list", and most importantly, the subdirectory holding them in
> debugfs is called "sub_fdts".
> 
> Update all this to use blob in the naming.
> 
> The only functional change is the rename of the debugfs subdirectory
> from "sub_fdts" to "sub_blobs". Everything else is a pure rename.

Without FDT 'sub' does not really have a meaning. And I feel like 'blob' is
to vague.

Maybe 'payloads'?
 
> Signed-off-by: Pratyush Yadav (Google) <pratyush@kernel.org>
> ---
>  kernel/liveupdate/kho_debugfs.c  | 50 ++++++++++++++++----------------
>  kernel/liveupdate/kho_internal.h |  4 +--
>  2 files changed, 27 insertions(+), 27 deletions(-)

-- 
Sincerely yours,
Mike.

