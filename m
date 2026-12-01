Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 050BD606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 02:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=Eb3kDZaq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=JCe3K6iu
Received: by kanga.kvack.org (Postfix)
	id 0BC256B05B3; Mon, 30 Nov 2026 21:06:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 091D56B05B5; Mon, 30 Nov 2026 21:06:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EEABE6B05B7; Mon, 30 Nov 2026 21:06:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CADBF6B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:06:57 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5D6A4120D0F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:06:57 +0000 (UTC)
X-FDA: 85493776074.15.8ED450A
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	by imf21.hostedemail.com (Postfix) with ESMTP id 295601C0008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:06:54 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=flapping.org header.s=fm2 header.b=Eb3kDZaq;
	dkim=pass header.d=messagingengine.com header.s=fm3 header.b="J Ce3K6i";
	spf=pass (imf21.hostedemail.com: domain of tomo@flapping.org designates 202.12.124.148 as permitted sender) smtp.mailfrom=tomo@flapping.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796090815;
	b=BLbyRcu63fFzrHoBZ6JhTXMnq4qRb6pd2zc5Ps4cJl+FJzziPv5ZxCa6RR5Qga9e+hucyT
	qUVFtDdAbafRMkkpwuGX3/iX7wpStYlsH0GKk1St9niH5lgBm39bKY2mvEpD91TecizR7O
	+FnQ+7BcSvYNYbQV8kcxxmhbXdQ2v8g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796090815;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oASwwe7CmOQVkPBWJ3/uwA2ARMDcyuDvGn9KbIPeAds=;
	b=54Xfa5+HfnXItajdqRwD4fiSe1oPhSnN7yDXbTIQ30YmQAHQmxS6TRc8NIPSkIL/1LgYNX
	7v5n1ua7d6h5FY/1mdTZVUsXYER/p2rTQO2vXjy9YH7jG3RUsV+lqmKhkeXPWjnnpTy1EE
	iFmiP0l92c0jGK8sTdot+M/PgE8sJtA=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=flapping.org header.s=fm2 header.b=Eb3kDZaq;
	dkim=pass header.d=messagingengine.com header.s=fm3 header.b="J Ce3K6i";
	spf=pass (imf21.hostedemail.com: domain of tomo@flapping.org designates 202.12.124.148 as permitted sender) smtp.mailfrom=tomo@flapping.org;
	dmarc=none
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 6384E1D00574
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:06:54 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 30 Nov 2026 21:06:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796090811;
	 x=1796177211; bh=oASwwe7CmOQVkPBWJ3/uwA2ARMDcyuDvGn9KbIPeAds=; b=
	Eb3kDZaq2F1bglxAFnXzfp7Dv07oF/89yszgCmpzHGGjBu6aCHKWqCmUmQTou03B
	/wphgryOuqOhMlRKSmTTNR2XAGg7Ha1PcDcAwFN6txb+WjNWbM9NXk5E0iSKVL0P
	lG6api0Z4OW5k2zQ6UdIKanWb9HGvDu7uqjKQq5/IxzoF4PunDvtrbTvoeHvt9+Y
	gSMsOa/J/ICnshfSiz5PlLrgbJaCuzaRIjhY9IpJ2PEFaNiAYmOrdTi7Y3EGoQ5q
	+3wttBodErHUjdIkfjDGrEdTKotjzTiKCgOdvRWKhqcrvw7V0Gni4nCshogYLFyW
	4AXw61jI7br/ZvytgZHrNw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796090811; x=
	1796177211; bh=oASwwe7CmOQVkPBWJ3/uwA2ARMDcyuDvGn9KbIPeAds=; b=J
	Ce3K6iueu3Al4BVWb4pvMcPpmtgzrL+5B20KsefQDgzGcd/tj13Nvrxj8GS5Ezjl
	dJBme7670ci2St9FKsTtu/h+5vW/Nq0N1JCE0l2hKY2K7aOSfFKQrLOi/qwYnQGG
	+/McDAsDCunhMONLkg8W4pxnMhS6FeGz+/cpXYJVF8fYtyhwFRm9BNN58xRRsAF+
	LHzTOJT53AoN9WEYfRBuOfqOy/SvGnowO55qT79mO3qF5/fOUf/+qqdvmoimfv+G
	Ur8jXibVOTzquJGkxYbenQzq7PxnfH+JTCYZi4Pw9OrZSG4pc02Vn5zWCH8VaY4J
	3K0n49JS25sA8bfT6lozg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796090811; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm2:rsa-sha256:r41TOR5VPS5GVYY/vu+6uA1t53NSNLVacjAf6WtwzxLj0A2
	S20N0YnQwdRWxBqy1DyqAbCCWTedO4vO2789POh0XPhXglCRCtBJE2M65nFTYzMf
	yAdNDJ2aAX8L1SCNi3EqTQB/2pzrhbomf45Ps4eKFIp5W06EMzWWYDwFwovx8utn
	gyXhNX3AnRIVDRs3ZF2UWoFrgTtpfJc8mDfOGL3vYIjtyxVUi7JUVaLZtzzXpvp4
	BWYTKkd0eb6gzhJJd4k5RptGmxYVU32yzMkN2W4mKDphSAo6P+rSAN+a4IUNJ4aK
	dalUUdZ/dodoPoltvJ7BiqLWJOAzj5M3c4R219g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:BXlVZ7L9l9yNjhH2CP1d/3yvc7GdFYPoPNDEDA6tyPM=:qZetpIB++megP9y7cXvXHO6sys8ZSPDL9YMwzifggMA=;
X-ME-Sender: <xms:uysOa5QcJY2niKgwztihhyThfCt1NK5dsGKpZ7nvD0lFDB9slNuzbw>
    <xme:uysOa7i-Er63z-u8uZy0iT3rwRSu4PgUnTJhn4a2ZHKSqRBnYPrA98uU39882xeSI
    fx9L2Ban8Ju8EZwUD17lljr8hz_4mSK8NJwzMZTQmz-NEIRKmk2yhHs>
X-ME-Received: <xmr:uysOa9ijk3E5kgJUdHi81Nn1QUzjYb1Q0E39aVYxHO2O68wPQpoVzX9g3u8_wPIfWDzdqRjGByMFN-c-tT5wzE8s>
X-ME-Proxy-Cause: dmFkZTFr6lxIZ5EJxbaXR4ziAtb/A16nne3o2gnHCum4BQu2xXWasE+GnQbPtDstOnsrO/
    BHbIYBrGik6ZxegOF8s41PJztkrR5/GKHuZZhw6qFnLMDrNAyMfmB6wjDnyqkZuCZxIe0K
    ogdVfF64VS6OyOhpGw6LV1rmi4otY7+krA8EwpJ7mPYf4Hrxvbldc50MEPESFSmcODZfx8
    76MSN2J+peKsnza43p0NYIcjsSZdYVzXGLCmGtqDlOlhobzX7EM1k8MjUYjaW9SZ6ypu/U
    enzzNoafi2MsmTSFoz330U38gR2uOAtA4bUXnCj3V2zFt2lSSW8jWCNviYBQOmvMyUcsPP
    ymEvtUtk72GhW+sE5GLW9Fyd9E+mYHf8U0njYbs1GrgPSv+hdjINDpY6w6pYe9GC/VStWP
    PDY/2AQXnqwoTaJC4AwHEICkBzUkKXxLxdlfBKpXSjK8fbPwgJ+P5aTIZHfP7B0pW//gtf
    ebLv39N7qlzZdQN3HpOrexNuEnMp/xvjwpJTlKmITTSMx6hljaR4J6kQgjyPK7RlewLyRL
    Up6kDVmDlg4Bxg5GBb/AYzabq4nnWE0GK1bOme3NTu9DpQ1xBLFER2pd0xRFcptHrRKNFv
    0F7hcT6rinDURNGEXVXTQ7Y0pNOj1FLVw0lA92EptIVFzr9GtN5U44945NBQ
X-ME-Proxy: <xmx:uysOazZqS76Fkv-5YiC_Gvs8GFel70cI4QrMfz6pOZVJHDG_nvrTWA>
    <xmx:uysOa2V8ByEhYJKNsyYYLVQebb_POuDT7TGtUAnQlmf2E6PKd7wD6Q>
    <xmx:uysOa6hrBRHMVsEvbxU51q8f8A5YZAC11JRdi7-OupNdAFhw0UUUMg>
    <xmx:uysOaxnQjSLa7XlTlQLY_HRoCB0a9xT_wdK51uMLrVPSnsoULi6PSw>
    <xmx:uysOa59d_WLQKzndW3IUz2Opwdic816tmVLyE1e0mY11IEwB67bXxBwE>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 21:06:46 -0500 (EST)
Date: Tue, 01 Dec 2026 11:06:43 +0900 (JST)
Message-Id: <20261201.110643.1613182710699989646.tomo@flapping.org>
To: aliceryhl@google.com
Cc: mbkchelofficialdev@gmail.com, ojeda@kernel.org, liam@infradead.org,
 fujita.tomonori@gmail.com, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 tmgross@umich.edu, dakr@kernel.org, daniel.almeida@collabora.com,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 nico.antinori.7@gmail.com, linux-mm@kvack.org,
 rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v3] rust: mm: warn once on invalid VMA range
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <20261130141543.3699023-1-aliceryhl@google.com>
References: <20261126145257.192636-1-mbkchelofficialdev@gmail.com>
	<20261130141543.3699023-1-aliceryhl@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 295601C0008
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 6rw1k5dp5hc8ga85dft39ta43hfx8kjr
X-HE-Tag: 1796090814-134898
X-HE-Meta: U2FsdGVkX186ACvLAWA4ly4uE8iaZ7Yp4AqqPOVNUrZObpJpJvU3Z8E0iB4rHtlJa9LWujNjBY3424lIssQ+eLn9y/E3B8JV8rbg0M9KzFMSjfWjdc8MdZQdUjEBVVKyyDOxrgPvqMPxr+UlPm6rwwhwCNZaS1AXXyrM9ojuwnfe9a+70UwQJTA24xQ646DCx9hj1sYVEnaiROloBARfvtCL8XIBgYbo2v3rDxtsu/idjJ1Fs7YMkppqJgvY1CFaME5mOWWoQObNQVjCbLgRqJdCWrcQ2xky5BssWLty8O0oxAKRezbT8otnLbTm4pWn5RKyvdqAOUVcEVgAuY/I1GlEKPqk89+GltmsBuiDQWtNXOk5zUVYNOitRM5GCVuAL583605n6qJZJ31Abrwi4nvS2T/uLzdoOTGej8PiB6Ucez8WzvT/Q2dfxLvPvIQwt2yjnDGUcvE4p6jLSWY9x1YqHNusJHo7XZg7b0MQc3HwgaNKp6Ll938rNy0PpXC5AUytLg47skmgD1JL93zFnnEVjO1Y4Wj+1gzRSjuEXc6UoDqZYL39vJQ6OGEr3Fw3exGhLaBMtX28e4/11FO/AsZYXBWd8CcXrACpx8nwZjY1Vc3AU14MOaj/4vgghvGLsvuP+R5kXiY8Fanchsf1LwTxF5STCGeLjSv/4wROKAPT2JQgo26iyDXS3bUYwFBOSBF7E/iw5jLT1UZJQF4wQ8wwhe7dwWLmGw+YcSsWRk2qZcWC+1dFw5q10Qpf1hoYFo/LOtZP1tGpBmCm4LT/I0QMVmNXoi17zHc1PaDGK0aEAhy+/6/RkHdDleQtkeoNvH1DS15K5HMm2QXpzldObB2vtd2iKesyRH1USjHtnxa8QigseH9gOkUS9ngooAmCjvEI6LGeZFztOefBcw9vJd6GoaL0LWw0QS7FBbghxs0hZcGf/+NvXfrRYKsdRvPfXswA53BPFI3yPvo6pCd
 xkgj/9UM
 +4im3WNRLOzx21IXmQp24nUR43L3whJWgynJX4TxHe/h5gy0CUjsqy2RKxzZ7FCJr6cs6J6fU/EuBA0wfL21Dpeho2p2kl5jT3mnHq0bfIngeP4AaEOwCGDCNNq27hMnyG8cEIEvN+p+4Q0DH8IRGBRPyu7QiiYAJQJsvLIcL1ILlg/If0GGvaNFwADiM4Q6tG0q2cG/RP/sZOO1Sg0QHmmAxkAWCR6iZBk97woTlXWNhnvXdoJ0ICyZPoLpLR75Fgmxxfvm/IBnAmY0y7xkIP7vLkERXrifAFr0iahqoNTdmUM4UAHB8MFF+9AJq2yGFo207XIit1VDmt8Mc609Fk2KZvErlk6f3NAsOcl818VGa5LwCD+it041mHR2yreSk+RKcwY/PmTnQx5Z4mQ+Bt5bvPYud7Ve7HEv1mng2Xh/r3Fc0KWbV0fZkPFIkKlcm9+9O6LcaB4HU94018+uZlUawlHbo3lc0S4+DhKqCC10fY/oUxqHxBWWXfPuaAzBQ0QzzClsjKOWjaRnzvC7rx91HgnfggmQJTUhve6VCoanpmYdePsWC41MqjKulbj3rBsk2SVCN1XF/dpoYbO5mrX6agemPw5sn1tT8re64oFoDJV29BrS3qbd8safYcuaV374VaqqkE6D8zov6tecESL7OKszcJigr1rI18nQABMS77NSCXowxrwQveGTsiJGgiBGxC5Y01F9U6JhQ1DxIyS3ssKkBvoZFK5XiSVUmqH62H8IsGT5Igthnc2lA1aYQHBk3Sg0pZYT/9hZrX9urkwST0p/jjIFX9MuJ6t/SAmGtjFBvm3WfGf93s90lxpWljnUu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 14:15:43 +0000
Alice Ryhl <aliceryhl@google.com> wrote:

> On Thu, Nov 26, 2026 at 04:52:57PM +0200, Ivan Tverdokhleb wrote:
>> Use `debug_assert!()` and `pr_warn_once!()` in
>> `Vma::zap_vma_range()` to report invalid ranges.
>>
>> Signed-off-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> 
> (Minor nit: the struct is `VmaRef`, not `Vma`.)
> 
>> --- a/rust/kernel/mm/virt.rs
>> +++ b/rust/kernel/mm/virt.rs
>> @@ -115,8 +115,10 @@ pub fn end(&self) -> usize {
>>      #[inline]
>>      pub fn zap_vma_range(&self, address: usize, size: usize) {
>>          let (end, did_overflow) = address.overflowing_add(size);
>> +        debug_assert!(!did_overflow && address >= self.start() && self.end() >= end);
>>          if did_overflow || address < self.start() || self.end() < end {
>> -            // TODO: call WARN_ONCE once Rust version of it is added
>> +            #[cfg(CONFIG_DEBUG_VM)]
>> +            crate::pr_warn_once!("Attempt to zap invalid VMA range\n");
>>              return;
>>          }
> 
> I agree with Gary's reply on v1 [1] that we actually want `warn_on_once!()`
> here rather than `debug_assert!()` + `pr_warn_once!()`.
> 
> The TODO in `zap_vma_range()` specifically exists because we want a real
> `WARN_ON_ONCE` here. Fujita mentioned on v1 that he already has a
> `warn_on_once!()` patch that works across all architectures (including UML,
> ARM, and LoongArch), so I'd prefer to wait for `warn_on_once!()` and use
> that directly instead of this change.

I posted warn_on_once!():

https://lore.kernel.org/rust-for-linux/20261130230914.739923-1-tomo@flapping.org/

With the current Rust Binder, a bug in user space could trigger
WARN_ON_ONCE() here. If a process unmaps the tail of its Binder
mapping, the shrinker looks up the vma with inner.vma_addr and calls
zap_vma_range() with an address outside the vma. I reproduced this on
QEMU.

Shouldn't this be fixed first, so that only a kernel bug can trigger
the warning?

