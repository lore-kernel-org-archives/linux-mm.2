Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6007606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pl5vbPk/
Received: by kanga.kvack.org (Postfix)
	id BF7886B05C7; Tue,  1 Dec 2026 05:03:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA8CC6B05C8; Tue,  1 Dec 2026 05:03:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE4F16B05C9; Tue,  1 Dec 2026 05:03:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8EAE76B05C7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:03:10 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2F5B4C0E15
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:03:10 +0000 (UTC)
X-FDA: 85494976140.25.9E19B95
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8577C80002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:03:08 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Pl5vbPk/";
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119388;
	b=XQ/pIthEbC4hvaciru8gVDRHnqDbpo1Ue2V0pZJcSXfZqZIB93sc5lECJ870WpxWZMJkrg
	Gi0/NdmLLjLW+j+XYlMxYCyR9FWIjXoXGvK18OM64nORORCzoPgFWJ0+Gt9w0w25dZKz3/
	Azb+ivbNyij8gfvRLSvqujgpcIHTrvY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119388;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dZxqesNEMV7e0p8e4urkWf5fmYPn567HRDBnv/Cmikw=;
	b=NVYdUTXBirVJlRpK7h7PECU65HWwAC8/MYyuQK9OUERsBaRWG55vl9z33hjBO4hqyeUSgF
	xIG4He1oXEJVHvxO5DB1p6cwuGE8+ZMRtenCjc3Q6mITKxTLNpe1hjYLndTwlT8c34SM7k
	rLygzeyOmm+mfrAALp/l1gY4Cy6Ii1E=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Pl5vbPk/";
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 22631623E4;
	Tue,  1 Dec 2026 10:03:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85CF71F00898;
	Tue,  1 Dec 2026 10:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119387;
	bh=dZxqesNEMV7e0p8e4urkWf5fmYPn567HRDBnv/Cmikw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pl5vbPk/uDjAhcn+0+TJd0ErW2UkL0+46/nhgTWqojgGGP0t8BHCalaHZ4ATg8wqn
	 4eW2zzH9hGkkVNAtmqys/Z5OXtI06N1Q1/d6f+cDshyGMQ/qsT9Umj25DOfPJ+etUV
	 OrAW4IjReEd+W1i9NlecIyOh3oHFqPo4dUbUnc5mY480/XZX4YdH9ynIAWZaPLssdy
	 zcUIeU4wNRSzhPvCnjIgaLjWhNksec156l4kNFMZtmM+cKcgheG85n0+03wdgTXwu7
	 G2lF9Q9+CVjgpvxjsdpymw6xTUjOL5iQTHRSqg6o7z73tuoCX68a18/jk0AkyDbOS4
	 ziU4cRiT9Va0Q==
Date: Tue, 1 Dec 2026 12:02:59 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, David Hildenbrand <david@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>, Christoph Lameter <cl@gentwo.org>,
	Yang Shi <yang@os.amperecomputing.com>,
	Brendan Jackman <jackmanb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>
Subject: Re: [RFC PATCH 6/6] arm64: mm: support PMD page coalescing in the
 linear map
Message-ID: <aw6bU8Tt9x9GlTMa@kernel.org>
References: <20260611130144.1385343-1-abarnas@google.com>
 <20260611130144.1385343-7-abarnas@google.com>
 <799181c3-a1a1-4de7-bc6a-576d3282efb0@arm.com>
 <akuieSDlbYdHnkCV@google.com>
 <aku8zidRtXPe_Rle@kernel.org>
 <awQLqYbrrgwUycxP@google.com>
 <awgbKPpwipkwkXPY@kernel.org>
 <awk1N98I7daqXHPC@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <awk1N98I7daqXHPC@google.com>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 8577C80002
X-Rspam-User:
X-Stat-Signature: mbwgr3mwogmbiwwjhewf7pfxy96hkzrf
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796119388-696807
X-HE-Meta: U2FsdGVkX19vVL15vuY2Yar4M56lfV9LAANxEUpnKLZQYTB9uJ8RNEJEtAf+QEF5HxOak2KVqkY1mKWCFmMjaoYdxCc8tCZ4BdZt5gkb989mggZvP7Z7GIus3NrWLkCvNzarBAATAAbBmifLAAIwzRzPRpOiqL1jTPAg6zZUJSN7QkRRg+VSUFQZmIPchCs5ZGAMjQaNhcei/sGMoPShXO2iN3WUsT+w1bUSxUA9mG3p5fOO0TXlkBQjnr35Hn/ddjRP8RiPlN/OmmFwODCxjbGremhy5fpvY+/fU8kiuP8a0TK455eSockUzIk7roj2nKhLlsHT+ZcpH16+D3I0+DTrGlWv7479PiClUAnq18AZRwCI8dAz1gFF85XJHEldTTdQMsj+QQD872LC68ixRWT9LL6vBR0F5avGxfxGlphKmRk72yl56YcpKN1aiAdW6kTkxA4uObDaEZSXHODxLumwMPlASMKFQpqxugWRHMUBHOPkBALp4r5Pr17EcpUytZKtwYHRwNF/jp/R7vbL5Nm5M47jtP3Om+6fwe7WMTVCeSG+6YA6Qe3g7z3le1h5Yj4Fl/BauUyV17PL6HVfAt6KlmkfPQrS4n5IUnVWGPk/JfJ+EnuYd6aRy1jIq+O81RXTmSDyK/3dmozMZgP3SIsVHx5yMR4ppL6DX5d7QYx3e2icMPvAy4BtI4zaYtp9zLVvedjV9vJMBI7jVl7vVCHMiIPDACHb7xMBNCXZNvLZSgFVZP1NSzidTzEDvk3g1u2pdzfvOvJ8iTSFbVBwCYAyIwaiDuPFfaRZ8d6eSlR1FiLU0ECiYO3t+lzV78PEpGD92S4m9fuDt6LX7NptkXJAxoLy+6BIaD9CNPypmN8ph3ogW4RV95Gm08ZLSNMVdlMCb7dk/JFp7o5SUiI4AkJqkLshoUTX9h9yj4DX9Z8WUXeeBqMO/DY9ibwym7MNow1Wac7UWD8kRKaJrl5
 2Ju68/CM
 VCJZcW3s1XZGdKQoD0JDeJywG8teEXrv1h+bD+s2ClAM74CHvQVzuGYdovUIe8fhbqKeRU44Exxur6TzG/dBoCW/LcG6wfouBghl0KY2UfZz9oY3GAf0FEOjrje3w+2le7l6Ud4ybGTIZvNMGyIapQJmEcmPoSEIe1wecOFZanl5Cb8k4ON9VFQxt41Sw5znoPPq2P0VY6tfdRt/6McinyogCajQ3Rwe7qAEaIgCeeSnXwjJ4KQMlpPo3Fs1one8vYnGu8Hby/LnSl5B2Mi8IYn1oUiSKH7GeoL6tZqNwWnxaV1kZtpAvHdQA1OGS+TQMVYrAdOWmSlwnaGQypE07YvB83HeEYgiDoCMOfVKLraRju5g4Fq6GzWljvnketcuwksulM5THv+ryE5vwKsGt/S7UqvqEr/MuGDjQ9FA6sM6i4H3aMLE0m2UcmZaVjhG6N5Ve+YoMexDrVzWO9ESklhPvCU5XRWHzdF9/Jc2qAl2c8IT7YdEogxsiXyzISernawMm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 07:45:59AM +0000, Adrian Barnaś wrote:
> On Thu, Nov 26, 2026 at 01:42:32PM +0200, Mike Rapoport wrote:
> > > 
> > > I was wondering if it would be acceptable to create a try_collapse operation
> > > in set_memory api that would tell the arch code "I will probably not touch
> > > this anymore for a while, you can collapse if you want". And call it after
> > > predifined delay from last execmem_cache_restore_rox call.
> > 
> > What do you mean by "last execmem_restore_rox"?
> > How execmem would now that an execmem_restore_rox() is the last one?
> > 
> 
> That was a bit of a shorthand on my part. What I actually meant was
> scheduling a delayed work and select a reasonable delay that will
> oportunisticaly trigger after batch module load.

Thanks for the clarification.

Yeah, adding a "collapse" API to set_memory family is something to
consider along with the other options I suggested in my previous reply.
 
> Thanks,
> Adrian.

-- 
Sincerely yours,
Mike.

