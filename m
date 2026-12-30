Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6EDC2606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 16:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obxScStn
Received: by kanga.kvack.org (Postfix)
	id 6606D6B05B1; Wed, 30 Dec 2026 11:07:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 638CD6B05B2; Wed, 30 Dec 2026 11:07:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5758E6B05B5; Wed, 30 Dec 2026 11:07:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 330D06B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:07:44 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B42D2140BDF
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:07:43 +0000 (UTC)
X-FDA: 85601130006.20.08AFBA3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id F1A1B40018
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:07:41 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=obxScStn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798646862;
	b=KrIr/t0BBC95etuYA4Rpz8NX2HHfbMZrleOJ6271nbtkBHsXkls0gy+85ap03Usf5/okv+
	kHpdFRcaXeDP8kF3FvkuxlEHVnrL7hfXDEV75IeDMXPmdFepZCEAB2MDtoTA7xmzjFmITG
	u3fZmU7xe0VebA7Mm2Bvw4vv/m9XWt4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798646862;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0+VgBL0UuC+5bo1YxT2EM5cBD+dpbRvQgpRuFMjNU2s=;
	b=5QGUvdiZsQXCaw2jlUIcV2VJgMn8r/sIptJceSi1t50a6nZkIbs4QgHGLveFyza4G4faJM
	PMqapXnIO/Bwz2tMxkktx0xUmYSSpiHUsb+6nDGRH+VLpqn8bArannhdXZeW8fkHVN9yA/
	1tUyfbvaLx+lwFFptN1GXHzNcAM0Ojc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=obxScStn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6EE7460E14;
	Wed, 30 Dec 2026 16:07:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921041F000D9;
	Wed, 30 Dec 2026 16:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798646861;
	bh=0+VgBL0UuC+5bo1YxT2EM5cBD+dpbRvQgpRuFMjNU2s=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=obxScStnjyjsRKvmPz9xuigPIjg7VsrqolMEuCARPuj0qFIQawsaFD9Tv7kLCrld/
	 HC3VnFx7UtGpjhbqvolQuIcpi7aHPWKhUsw8174sCbJcE9HQqiWIa6WsD/ZT0LFb1z
	 E+Bz1NPY6FntI5ONxTPf7zPCeEa1zzu4ug1XINPw1QsmO5T95hPJT6U2vpwgOgkWVu
	 mSX6aHkuchaaSr9ro5S2Tzg1SfVgVz4qaCUAvI25H6RM5D9uhnUeV7RYdFc+6sL7EM
	 1dlj6lXLL76GWaN7qeBCo/vmV13e/fyVmPZN8g5gcps0HJNCrOuaN1vgRtxLDQcxQM
	 SuwysmaL3aHLg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 4/7] mm/early_ioremap: check the mapping size before
 counting pages
From: Pasha Tatashin <tatashin@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 arnd@arndb.de, bp@alien8.de, dave.hansen@linux.intel.com, david@kernel.org, 
 mingo@redhat.com, pratyush@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <179861776034.2345675.9769484159773129082.b4-review@b4>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-5-tatashin@kernel.org>
 <179861776034.2345675.9769484159773129082.b4-review@b4>
Date: Wed, 30 Dec 2026 11:07:38 -0500
Message-Id: <179864685836.942462.13747376399816006890.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1272; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=zUrA6Ff6OKBBmuolWjG9iDb4OkGbF8NvlRKQPEcS0CQ=;
 b=kA0DAAoBu3coTNtzet4ByyZiAGs1LEqhsmmjDPYizhl8SFPLnahkdtQ2BOyzeexm4OHRkCk33
 okCMwQAAQoAHRYhBEExqpPstG8a8H82Yrt3KEzbc3reBQJrNSxKAAoJELt3KEzbc3reYlgP/371
 e/EhnJzp1Vwrjl/A+ep0/pz/nK7Mr8QmM0XNWbOdsRhrgfVdzIUb/iKfmOvh6VvgXvLy6XgzsXd
 2rkJCGRRv0wGVJMsRQVc8wlzuZoRMxiw3oW82XbqlAqw+GkP+iry3rwVyi4XzLVC++apgE3FWSc
 KyL9d2rl0QwVQE3xHiSLJW1DCR/Dp/HGp+TqdN542v1tZoVukLoPW9hRUKvTEb+ppPDvcuhiyEp
 i6gGz35Q+T6/38Te4TTAOtYXJt0L0QArkDkzWlo/YVUYIspsreP5QAvCHUSYjrfMGR87iETRzmS
 VTz4b6P6iLKpcmu5IWL0XSzk7ZLCoN5EcJGC5COUq7+DWLF8mI8COuPIVLWq2FQB/gOX370srRQ
 /TN4f93hBxSmoYXF8tItmMmRhjBdEba2saz7iJpWBvO1dA4dScKcTt0bCpwubdsCmC3i3GPBsd2
 V8cwE+XLjxCIn+Ck9k0QlHl7g3LRglu7KoeuNUc294hrJyQsMnQv1h28UQn5m4OdxyQFsW/NX60
 AH5Aw5dQGRmW478HhelWl/mewS9kV3xTc2HQ9e6U+wBJrsAd1xzNgRjP6JAGOXPXA1j9P4u6JhC
 3ojxfekZ5u1ZSe7JGQC8HRtdGDWaoTd9rkcpe1XBjFtm56zNJdqlrtAQ8SSVMEJS0pltheWl6Xp
 Tk+NK
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: qaxih468joutzoddzzxrnoug4zjec6ur
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: F1A1B40018
X-Rspamd-Server: rspam07
X-HE-Tag: 1798646861-595748
X-HE-Meta: U2FsdGVkX19WyTJqu9AqqRN2Tj0dMV6SsjNu9xqvH94pAVatHtpX69Lh7kZEHfgK9h6kWvAblp/owTZ+Xp+rWV2JDPeCKsppBUVVZIgUnmEcTrEctE8YcNX45woAAQXHl0nRE1qpJFzJaxLH9+AEXIV/wLRbtwNOR551LqlIVzOIyogzp8/DIe6+zoN/OHfh0mVwX6ZDg00nfXIhz+OpRoMFxL/BAiFjxbZxqWvarNhqKtNy0FRHPX6t4yxh6fcVELxa5n2+VQFNNymYmZpM4YqyXqYX8vW/i+q3b39jgDCgfB39btbPqy/pIlF5d9GPbVeoacLw+8966rm2SE4Soo067hd48MUU16RhAh8SxsNzb+m78DFg1oNdabiDc+01GU7SfSt7Wn5xB3x3Bvv2fsnesFee1eJNpR69B7JkdaRF2/FU36zJxc4df4f2ToE8pHXnVquL4F2DnY7BdSnc7NFu5ujqq6DaGN7SFBHjyLeLkioepf64zD3D+rVFMMJu+RePlqbmokuBw2CSYe1hqqBOctR9AZrVtxaewYMVqz0/MpxiAQvJ4cul1PdZvAUMH9WsfAImfrSjbDzkx6H1yZHGJ0D6g4fIWASUO2jYxDv5UFH6bhl+0F9Yn5SGzgmE+13vfKENBSEi86+BZu50Q9ztRpfPVMKkmlSVLY0U8nGqZo5ZzPkS7L7u86WeyC+whO55bOS+BfNtQVyWgotbDSEtseji/WxK+DEB8bjrqcQl484eGcgw7a5uGAIkfxRFp5hSpizw1pj9RResGs83czXpYZI2QtQS+nacC8o37tmbHGlqFzWoGkoFiEczKs/fr+c7DoLMyvgyab5wPgfdKXWI1t7LWP3jlOpBWVSURYyo8Znhtvv524iY3AGKut4skG5fCeWyHOXMTWyZYHTbxPE1noennOAzdkxajcUYXsDiMU4wB2rTaHemAnJUpc2hr12DEh/1wiLCt0xiUJ3
 wI+3J9F8
 0AbIr7OvN39fXts3eG9h0cb4yVb14pfixbx7StWqbQ1c7VG13jghQWQxkbDC61qPFX9/0iCyyUdMcOR3NFVNt7DCASOwYWDcZpBa/f3zyLJcyC9xjKb5OR9n3Ha5riMPxYj/e68XoRnptq9CjxdH+2vgJlplD/Kg7dH0buckeUuFNZk+2y2k0W3IKbM/De64ugY1uIT5813R1uPwmn3thritbSOgxpWJBFdFYp7CN1oVDFReGlAYZosysOpJ9ozKbrHGjVNnWnqoleff2W6S96eBb59a6y1PKJ4OQPE/Qw1bmDVq72pQiSmQ8iYsPoqVAXmVGdoGT82Wk0AqBOjrolwoE15o4731T9hpYrkdby6NOuVR8GzyS2qS2KLRSzGzvvQmkIIRz3IZbbDE3oRNWoX0q+dzWl0KOtDNu00DcI7O119e+Pvp4BAeFaV9SulLLaJtw5jr9gWH3ZKTLgfpJYOUlQotKwUZFvQa47of4qmNHn3KvDj1Ntvh5PkFW6fX+46/Qq7Q2uvy25R8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-30 10:02:40+02:00, Mike Rapoport wrote:
> Hi Pasha,
> 
> > __early_ioremap() converts the rounded mapping size to an unsigned int
> > page count before checking whether it fits in a fixmap slot. On a
> > 64-bit kernel with 4 KiB pages, a page-aligned request for 16 TiB plus
> > one page truncates to one page. The caller receives a non-NULL pointer
> > but only the first page is mapped.
> 
> How realistic it is to get an early_ioremap() request for 16 TiB plus
> one page?

It's a defensive fix, not realistic with valid data. I'll drop the
Fixes: tag and update the commit message accordingly.

> 
> > Check the original byte count against the space left in the slot after
> > accounting for the offset into the first page. This bounds both the
> > addition used to round up the mapping size and the resulting page count.
> > Reuse the same slot limit as copy_from_early_mem().
> > 
> > Fixes: 9e5c33d7aeee ("mm: create generic early_ioremap() support")
> > Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> > ---
> >  mm/early_ioremap.c | 21 ++++++++-------------
> >  1 file changed, 8 insertions(+), 13 deletions(-)
> 
> MM material? :)

Agreed, I'll drop it from this series and send it separately to mm.

-- 
Pasha


