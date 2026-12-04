Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C441B606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qa2N+l0k
Received: by kanga.kvack.org (Postfix)
	id D9B2E6B05B6; Fri,  4 Dec 2026 10:48:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D72C96B05B7; Fri,  4 Dec 2026 10:48:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C60C46B05BB; Fri,  4 Dec 2026 10:48:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 97DCA6B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:48:15 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 208FD120487
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:48:15 +0000 (UTC)
X-FDA: 85506732150.13.D97F2F6
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by imf30.hostedemail.com (Postfix) with ESMTP id 56D3780005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:48:13 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Qa2N+l0k;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of 3u-ASawsKCCgWYWIIRHVERFKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--suseendranb.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3u-ASawsKCCgWYWIIRHVERFKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--suseendranb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796399293;
	b=gbpOQ0IpP9YthsSiV+Z8cDVQRxIOr/bxCu6rLBg9DusxM+OQlU+oNfPQQDFuu7OhP97qKF
	E+mNOaHoVJ9eTh3kNhoFIGDYwheyQwFvnZcoB7oaePgelyViw+tlZkJ7c5QTwTUq/qrmBM
	i8bNRHrLwGcDT7muuF5nwnPJzhwdk2g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796399293;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
	b=xPo4/7IZtkVwmytEyaZBgYN+YJrZgJvmxokZX68y4//58I3r+iIqkTHbYwAYyiCQfmQpJf
	yyrB39W7fyhVNu0xJyvmViQ0GLNyOQL3CWlqEXpaTRG1Uhva+4r0L9VhQo8SudcozVfOkA
	VzriyAIQIY9cAzC8NH7KBO2TeflCNcA=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Qa2N+l0k;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of 3u-ASawsKCCgWYWIIRHVERFKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--suseendranb.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3u-ASawsKCCgWYWIIRHVERFKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--suseendranb.bounces.google.com
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1596190eec.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 07:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796399292; x=1797004092; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
        b=Qa2N+l0k2qrBao5S+LVNWDZHIRxEHUdIEevb2ysNCPLJqV7psRrqqfVuy6+B92S53o
         s+TaGHtz7VSGlwrl/5Xd54V6QtLuVi04gIrXrdp41zSblPxSSPCiiFx4fxAsxFuZxsvM
         i9yxCj7aA2dug3uxrRJIM7ucLP53j7SSuwAVsjI8c8FVAMR+GTs8374z+VpB8N0GPObq
         nuvo/wGOdes3802Cy+ONvdIfP6tVLMIv5RlkZaANmbkGW69POoHVU1svHVbjOQbqW289
         cnesFZeLB0AUvAtQ+Fvdv2HXA9S7TiZEh1P3vORF2PfHPthzvTOrYTZdQoZGll7O0D8E
         6SMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399292; x=1797004092;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
        b=dSK/4KixxlGxxZLZHx2PxV3mrmhc/bCKXX7zgaXVaKZQ42q2A5EnR3gowXlgdApyoN
         zcuexUHFhNacB1sKNtiLlIEq11SrvFSnjFtjSSFCSHKzoIqYUQ8TN3Ab//1NqazsxyAI
         1CbjzA0pTq40qZE5cTmzfRW7CRunnBx+p4nurQcXAc1FaiLNylNttnSVT6u46eJpT8UU
         uEybCIwaAvLFA+hLN0jZKHS9513c7L0oMBuIE9Lg2JpLbfkBR6YN2npCssWwJcxnNBnn
         0FGznKitKeCi6HdBoMqslBS31tOQG4xQcVjdUTKYLqckSJRf9BwIKf5Eo2YeH7qK/dKk
         J4OQ==
X-Forwarded-Encrypted: i=1; AL+hErE2mZ/jbRRkN6kNEByzPVWI5BfopNB+dX+sSf4n/5ZVpXN7y9McJK3bf028KKBw1p5rZMTyMO1/iQ==@kvack.org
X-Gm-Message-State: AB4q+uHhu/uIVxGSnGfjNXyFg2+kENo8Hdjp7gEW5IfNwNc4LkX32X3x
	buhIvCvvHPnyCuynWkLA4iFRIk4YyryzQjD3H8w3VeOLf2BFilhIKMriePqS5VYv3uo2sFGoWYX
	BTT/Pi45yczZneYGSC3KhwdTZnw==
X-Received: from dybnq7.prod.google.com ([2002:a05:7300:e507:b0:351:4a2a:1ece])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr2901220eec.30.1796399291578;
 Fri, 04 Dec 2026 07:48:11 -0800 (PST)
Date: Fri,  4 Dec 2026 15:47:50 +0000
In-Reply-To: <axErzFs_riTWoR9a@monoceros>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-7-suseendranb@google.com> <axErzFs_riTWoR9a@monoceros>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204154752.3621702-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
From: Suseendran Bhaskaran <suseendranb@google.com>
To: "=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: tif9ayf5x1du8oyn8n3xuomoceb43fgd
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 56D3780005
X-HE-Tag: 1796399293-334343
X-HE-Meta: U2FsdGVkX1+LM4B2Lq+onRrbZOKimNS8r58mNJY5BHqA1FhoRPQ1XI8E4sjHv1DnYiXH+zdQK5piU+5EaCj33Em0wcQrzomeSD2EYBEEm8460OUjVs/QwpcJvBNlUMxPuIIvhtf6we/A5euPSDOGFIoSRAW8jzLGbcs4c779wRdzOKWXycr7K80cnKd/e7NkaXwpkuhzGz+/GbQCKtaw9ACuJvZQR0cNgd4gVtc4rD3oV51IG8Sq+QsTd2bWA/M/LnK3TFPdM4K36KZFoKj9xTj2Zq2wFIPgN7O+ZkhQKqWu2om5AeIkTTmEgsI0O1qHgkULamjNhb2m25gEnorbhgwXG5J6Cuj0KhygPQx3k51FeGbPae7JHaEXUzQHXPK5eFTqAfD9T9abYJ7SR9wJqMVnLNePC5muRvPNjFO2XP9fs92v5uAkb0ulzyISe/dwiS8QdkgGM59VNlOkEM29XzbP/KcdBRWryrg0MiYxOXpu3jGc2kSAO6fQwg6m32u4AW6YxPEU881yvs8Nvl+IcBzbkU/oZmhai0xuLQjvYz3W8dBsHI6QkqHomGLcqGW6ti9DMyYX6jnFdrvTezRsZa8TEIImtTdV09/PqLguPl1OcialgwZcmlhgQ/GuXNMrfcPDkFJ8jwzEzQECgnV62E8R/zzQrsoWfjQiYnvaygBubgZeOOaWT+sclR9NoEdsOhBb9A4fwn0pM4n0cY1YrBfmQdo6RPD41wi7gcftzULX6CtEszzSHrSCT9U07wFfDW+gtGaheSQ9kMGY0bcna5yoL75SbpUBQ2xsaCpE1Kd4yFUwyNm0Rqb60kt7Ficms2Y4L0cWmadPuLL1JaklSkWuBMPUBgnXxwxneJm7motgq2zxs0pHlKdoqmDU6OLI/2K/PM/ca5MR4uHjrfYlbUwCiAv3hF+U9MgqgQpQ0R8bfkfPsVfiwNOogB+/+UbYkirUP+8DO2oPOhtlbVn
 LLxGFhii
 hfIdtXP7SOzLX2kQIUoK96wqIthqdrGIvAPeEtX26dUSchXt1bFliCx+dgLbpjUn8aYTtcIEPJv130FCqt0eAWmXrjS7XiJ0hpPS3BwyK6HEZtQzIDKOsqI2dHujf8n87IAwSzMPDlrrdsENFVvt6cK58A21wCfVn++tWSNaAaWt6OJTZ6tXTBjRju9orEiKLguAs9khSA1xuNEC+XjUK6aJq2yzzrCebWw2c++im6mTbW8Oncc5dwxNlOWVDpm2RkxYIMC4dwLMHt+igr8+EC8yOEj6UXKHdnXRX5aEdRChYkuh9JJgWYBT6tWLmpt62uIiX98vn+xNNZpARZnDWs6BKQBLF9xamNX2zZtcoP+91PA9moW/HEGHrSNkn0DV8P6HygJY8WnaGOClF5xcvIRGx0quTIpq0YrgUIgxYnO80RqkIiLSYKkYyc32HlMN7V9+qXNYHg/z/NAf6ireNHtPsDCk3Zo4nBrU+tvUzbqk6OMF2qTMUO9W58cMlD8O8MJDQekzmWDFJWFqqWNXzrh6FMzDKNvHqb/fzr8hJ34Oym8YaNE9h+kRY+BdKTYeYojtz2wLLYzyPLm6EW7xwhfAOohRNCvpvWtXBxgYf+21iYXzC2RNc/bInCP9UGSDmpa1Q7Yp5OnWf95ItWzGSwwkwJG42T3pKUQWptYbI5yLEVjA5YouzWQSp868rwC0esjOLk9F0caKkm/CcpEisOYT1Ra/Qw62fzHfGFWZ3EHnf2qXcZoTqDQmaz/UP7ImZQg1sXCfygyICJStqsWuUcPp49IJZqljPeABuKzITf8zxPHtqGTxWBEmcCRITesl0vsfM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Uwe,

Thank you for the review. All three points make sense.

On Thu, Dec 03, 2026 at 09:50:56AM +0100, Uwe Kleine-K=C3=B6nig wrote:
>>  #include <linux/platform_device.h>
>> +#include <linux/mod_devicetable.h>
>
> Please don't add that header. I work on removing it and
> <linux/platform_device.h> already gives you struct platform_device_id.

Will drop it in v1.

>> +	struct memregion_info *mri =3D dev->platform_data;
>
> IMHO this should be const, I think that needs another const for
> alloc_dax_region() so that should probably go to a separate patch.

Agreed. I'll make alloc_dax_region()'s range parameter and mri const in
a separate patch in v1.

>> +static const struct platform_device_id dax_hmem_ids[] =3D {
>> +	{ "hmem" },
>> +	{ "extmem" },
>
> Please use named initializers here (i.e. `{ .name =3D "hmem" },`)

Will switch both entries to `{ .name =3D ... }` in v1.

Thanks,
Suseendran

