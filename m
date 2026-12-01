Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4089F606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f3ald/gU
Received: by kanga.kvack.org (Postfix)
	id 33DE16B05B7; Tue,  1 Dec 2026 14:29:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2EE226B05CB; Tue,  1 Dec 2026 14:29:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B7056B0613; Tue,  1 Dec 2026 14:29:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A63A46B05B7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:29:10 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3783BA0FD5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:29:10 +0000 (UTC)
X-FDA: 85496402460.02.CA0792D
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	by imf14.hostedemail.com (Postfix) with ESMTP id 2B04710000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:29:08 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="f3ald/gU";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of surenb@google.com designates 209.85.208.41 as permitted sender) smtp.mailfrom=surenb@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796153348;
	b=avJ2DULyvK/wAgzE3YzyWTMazu/8Hn9n550H4OXRNPRjLwAyV63eidyIcmmdf5w7XjPotB
	PQNYXLIAmuagn36JtpaBR3jYE+tDdl9gkmoJqV5fBWlmTpnS+54vVWJTXWNO+yAISzSxxz
	2YSNXM1kj/4SFfrJBN6HHhZznwOyOBE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796153348;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
	b=WFHFZCRuMqRVKisbiSCuQWvURhk2R3zb6zs/SbBcuVPIGqHRCs2dDS7uHcb8mfDuDquOrk
	uVIU9l2CwTgnPJwbJqGTIfdG+M1cZeCfFt2efEgkyEKr9uEPmzcB8uFVBVnUzk+wyFRUNi
	n6zEqwW+IEXjKpzojNEEpoEoO1VqJX0=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="f3ald/gU";
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of surenb@google.com designates 209.85.208.41 as permitted sender) smtp.mailfrom=surenb@google.com
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so1700a12.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 11:29:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796153347; cv=none;
        d=google.com; s=arc-20260327;
        b=pABfj52jEnhcnqwmpC+HjiWoCCwpg9F7ZcclDUcXHxe8o2YKYInb5UyuFKIqdhWwti
         M83B5G2WvWBNBOtJYgX/9yibIRfh+JyH1ok92LN5OtM2FNS1jagNgPSjbuW2nxGmM42t
         oHkfB6lSpCt+BeboqMxxbH8HW9L621x08pn5FHyyPvBVjTXVmyXZeIoEJbNfGRqw/cqC
         rdJgu48MljF88vdrNssZpUi8KT0K1Td9XkbR/ezlof3SgwqO0FrlqtISKzUPkq9ko+Fc
         uAGU0IbedU2kExhs4+d90WKo0A6k2m8eiG+7MgrLVNGswAMQGmU6DNixem8dHN2B7UZg
         fI5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        fh=zkaIwxvrjBG+//SoURWG2ju1IRlDsP8cQ9ujrRGL6tE=;
        b=PGQuJBJp7r81jUHTNIG9rkqXNerFEvxf057tFFjXerUmW/icuq5TR3JFGrgNLlW6G2
         kSRQqDlTAS4PV0u+DDs4tuBTab5zfR+mP79KCh2bNlD2uvBuVVPEnAAe3ZCclmIe8XPZ
         6sk4pQHmjjhZXatWB7lT/qQxLjX+gtlwEVPjMIRSAMbAPZwgYfKN194kWduT97kWCep7
         3NISNCD+mVGY1m81/4xdq6GMuRYKc+DjIGW2HULTpNu6kPH5Wo72PCdcXJlGOt0kIEBO
         eWnHFIxvuj+dsYf3BvwIEJd6FW5tyJLzxalv2krfad15zfeJx1CZ21KvVAdp34l9eU64
         xI+w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796153347; x=1796758147; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        b=f3ald/gUXsz/nijM2urcPPhgeB2HnDOE7CcMgvGXkibk+vYxqL96SC1ay7VFADF7yG
         rptxd5dFWCuQwAQH0Ve5uN7SoM9gC/zFn1tfDoENd7Ynbj4amA22yq31bKgpOef6rldR
         kaADoVcHa8Gh9IPf1ktVTepsbj/gIMxe2WspP08V9JsrRrIMKxBXXkEqV2lb2Xn0Dn4v
         4o+r+CMkMwlObDRQTux0q5ZcCW/iIqL+/2+sNvCELrEpvAXxPdMJsiW6F46b8m3a4aX/
         r2LIQT7h2RP8Gxi/AODjmi7EBEzlR5uUfeWsoJpEve9e+abssyVs8QF4Kv7MBWYWtJIG
         oTGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153347; x=1796758147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        b=a8D5DTSh6veb2qT1JDRNPlzMz2twkIFpZnvqtSD1lxlOeSK9HVOQsWzKOpArhmeMLm
         G5DlGoXmYUKqIPQ7byNEjLX1cYSmD/XovLZ5ZUnjoOcYZ8OH0RCEPgP6mLiwgNNihE4z
         /8l3iU01Jdd3Zle+R9m5FpIXV83OqZQR+ZB+MgbnXKnaM6sLvnrvxccwCa4c/ZuCENup
         qQPxe6vcJlCMwA3BcyJJGC06oFLFNrKTOu6qLVLzPO7Nf8/3uEyf+7AA+RQDXmkMynfY
         A4B/9L9lBFa7riQPlMktG/+65r9wvW0aOgro1G8L9abZeols2tjnp/JpkHwzWK6yHgEr
         U/jQ==
X-Forwarded-Encrypted: i=1; AL+hErFwuxv4wXCCHHV6wp28G6pqifXex0bRKkqvgNxQUDNwY3VPA3F97xXaRdEMOt0uEEXpO80t1iaUtQ==@kvack.org
X-Gm-Message-State: APuU4Z8T2xTuhCCFxBglxPIux39qedcgnMsgqtZejyx22QURn2k+QYZL
	Q1DkTNBkX+aSSiJZzFX4ITc9gam8bD1vZG5I1Pc651Lh5ADSUa+jwB3DbuVKO0KKeDdVdantyBE
	FA5xkNbYNB5MIXLlSU6M6Qd8h56MSRJcjZmQf6IZG
X-Gm-Gg: AZFdTZcC3Gi5CLBZywlYMuDzLgv3UpwwdSAusqh6N4KPk3j8hutMifzRkWPzzyPEL5U
	uJev5u6CughcqV/JgZJFdhh9bGKvAZg0umKgbCIEcvEJL/PYyDEGprWyQ7j5EbBGxEVrvgavoVU
	PzyjBFU3zlyExUTrDVkHJPpDC71enr0ErKAivI1Im08CTf/WWWjeNEj5yO/Cxv5LYunhyW34/Tr
	iXEIvkPBkMUDLggz4+KIM1NxhBlCUnMHC08gJpef1BXs3Ess445USVhH4c+iEUTfwQ97IWZ7TQG
	zPV1RGlvTQ1+KMRuuJRAhyc7xXnMYYuSc47eDbIGIfAXGWnuJwtmJvnXG1rBcIFjg9FEoxC4skF
	hKeyWtqe+WQJRU8V+2w0abuuC4A3b2p6NOd4QxxCT7vcJS44r6gn9uXDnAQ6RGA06WU7773t2iW
	uZ6i1G/FtDa2clOwmTpiS5DooM18I=
X-Received: by 2002:aa7:d841:0:b0:6b5:65ef:440e with SMTP id
 4fb4d7f45d1cf-6ba6edd314dmr633772a12.12.1796153346015; Tue, 01 Dec 2026
 11:29:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129202203.1183277-1-surenb@google.com> <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
In-Reply-To: <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 11:28:50 -0800
X-Gm-Features: Aa3M54rUQgmXSqlzzdQy3_By1AolAevrwMKQbYZJlwBZEBAnZOKt3EjOImQmDOc
Message-ID: <CAJuCfpGoBMP_+KyNHmgKWFJnah2_vcE3qAMmoVo3ZGyCcCakwg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: separate the fallback to mmap_lock from VM_FAULT_RETRY
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: akpm@linux-foundation.org, willy@infradead.org, ljs@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, jannh@google.com, 
	ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, 
	ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, 
	muchun.song@linux.dev, osalvador@suse.de, dave.hansen@linux.intel.com, 
	luto@kernel.org, peterz@infradead.org, linux@armlinux.org.uk, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, 
	ritesh.list@gmail.com, sshegde@linux.ibm.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	agordeev@linux.ibm.com, gerald.schaefer@linux.ibm.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: mb4d6xbwahuc8pi5mtq8pkfz3bsxett1
X-Rspamd-Queue-Id: 2B04710000F
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796153348-767016
X-HE-Meta: U2FsdGVkX19of4Y0Se6cZ3VSPkf5MrwF1uWYNFFWQxSRc3GAyjSOVL70EWULsEJJEKisfIjGaTkOhPOes1Ka5ZyfA44BVVqMHF9L3QLkIBg5k5n1BFKuNdZztjWNXtxeHtAk/WmKlcjkjIBSaQzPKL6EXy9PthvGwJc1rzV5EB6etkcK1gA9nWR9nrVtlaeIHbU+fv2p66xtKeZlZOiNj7TKKzaU3PfCoURtdBckdyXMuqo18UeIeIlmCkvt364UltziCjN+AhUl9WWEEYDKGEcHlOHJe0Zkg+UQTHchWd5yU9wFFh+z6rt97WwOcLZWgjNPaw6V143iJ1wgLcbXJqOzQe/QXywHgaa2YDm/1QeSvRRw4O4YGTQb8LKIHKxRCQSPxI4kpD4ivSV+FJHLvDpkvn9P4ox78qXiZdfJEoNDfJudTZV9ro18X/yPbxIwAuVMhy1NJLlA8Dse8f4P+8PI1qdGRdda6fJLBf3pgkF22L0LcRqlfO9eHc0k260TgDXYJjC2JWZ6er5nPCIh4WFwK46RUWxfUnZGeOmrUioVewbOaOKYsDO5N90jsHnJ0Dfr8Eg/BEBGA72EFhW74FlVJHKyDBJfft59quE4jKUg3ql2zxGoCiEjQUm5PCeaOL+kBhiO7a4CHTG69tlYSPSSpTdGeDXifQwCbuPVDDI9qgu3i35QWSkmKwu81LqZPB6OA0JQ1Oo726w3MsAf5XwW+Lzs3eS7MuCioASPG5LsvupnbMVX5lj+Rd9wta2lhZH7CLUkoHqLbhnh5E4BH3AuC/MfGoJ9HaehjjM8AGQjs2IlE1FIKP1jv3OS+pF0SuZerwq4WoRT1IDAOyoSMTiHfbfASu6ttbo+7NRspGHkC8eXJ2kdG7HJ6grXCGUIxW3yaLj031KFSwWoislbmtWJpjcwO65x4JYCqhorDpn+kbBNTXzsd0VkV7BInyWlMxue6HcDmf1sCf1ISSP
 t19Oy2SQ
 FMHMb3neaLl9TBBdNDgJrnOq+e2tIXvsMFSNPes3+FQ8jPKCRFU72uijLubbyXyWKKrKlXE2/XMLiShCePqx24cxolzh0jJt4g6XGoQY4iRbWBbN4YdQ5//ysbedfSyKoESa2oWsu2Hpf9vt2XfA73Y+kibn0AO/HB4SEvywZK4lx28EGKpJU/mnzBhBZNIeAq6UGoD0spXjHqbZGHzoT16H4sL7h8OIpnUMFpXPYbW9+7ysovkyzzWbyWqau8RT07trPBN7WNEbala22xlaETNmje/mGaPBnwhR1ji6qTkSHmMgSA2HifxNeHoxmIprDbaPgplddpL26I65iJhjZTIILYX276DmSBbSRQ+0RmbWhVaXXjJH69aU38HFGJb46ifHj6HYgKBzYj22aYZCKkg27b6HyJIqS7QooUtOwmrGhwH523Nnq+IH6Uk2Z0KKpedW1+p+VW0f1ckTWmrhbIlv3oyOPxi/qSCZtLW9Lg99wop8Fq1NiBmBOkdANeEl1ZlNNe3F70D8RLhZlu/xQ8aEkF/2WfP7iTcAsjLsD3wtnCb8Jar0PQBh6yZ+rjtMzFXF8RpjfMUuDf/94Ob0p7hahaa8lX/TYdhfqYktHLW7Iu+8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 3:08=E2=80=AFAM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
>
> On 11/29/26 21:22, Suren Baghdasaryan wrote:
> > VM_FAULT_RETRY is returned from the page fault path for two different
> > reasons.  Usually it means that the fault handler had to drop its lock,
> > typically to wait for something, and the fault has to be handled again.
> > With per-VMA locks it is also returned when the fault can not be handle=
d
> > under the per-VMA lock at all and has to be handled under mmap_lock. Th=
e
> > architecture fault handlers can not tell these two cases apart, so ever=
y
> > VM_FAULT_RETRY from a fault handled under the per-VMA lock results in a
> > retry under mmap_lock.
>
> I think having a separate return value makes sense.
>
> just wondering, whether something like
>
> VM_FAULT_NEED_MM_LOCK
>
> would be clearer while we are at it.

I'm open to suggestions, hence marked it as RFC. To be clear, this is
not urgent or critical. I just wanted to post it early to get some
feedback.
Thanks!

>
> --
> Cheers,
>
> David

