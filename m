Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3D1C606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 10:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q1R5T2Fq
Received: by kanga.kvack.org (Postfix)
	id A8FA06B05B4; Wed, 23 Dec 2026 05:21:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A407B6B05B5; Wed, 23 Dec 2026 05:21:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 955B16B05B6; Wed, 23 Dec 2026 05:21:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2D6196B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:21:39 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A5913A8EE8
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:21:38 +0000 (UTC)
X-FDA: 85574856276.29.58018D7
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	by imf15.hostedemail.com (Postfix) with ESMTP id D05E1A0003
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:21:36 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=q1R5T2Fq;
	spf=pass (imf15.hostedemail.com: domain of adityamerchant08@gmail.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=adityamerchant08@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798021296;
	b=6mXP1PhinUdT6YjWjmxs4/INe7BMCmGRS3Un5fdn6bx65Zp0BvDw6zGC523rZTirEMUBiV
	/9V/GwbW/GVNNiJbpoVLzehQBZ62NIB9B2IRKEbrihYcy4dGUf9b+LmWqJTw9r50ad5rzl
	E01Y9AI6idThAZRWwQLUJkV7Mlq3Ygw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798021296;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=St8BvJwDGYNErfkUaXsu9O4OTnEpCSyBDCxXOVLKcp4=;
	b=uqW5mompgnAjfS1oJ+VYs9BpQOh+P+vFVRna524iV3+blnp+sb/lKfx5wdjjWhhSio2oUB
	8l0C0KStC16vClX707oczlP/n2HN+POy8eZbRf0Ng0hQ5uMKBpVV0NyyZGBg1iB8s8Jmmq
	dllAxngr1EKwPoLCmyAK+3xIkX3X6j0=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=q1R5T2Fq;
	spf=pass (imf15.hostedemail.com: domain of adityamerchant08@gmail.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=adityamerchant08@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386bd881d39so647844eec.1
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021295; x=1798626095; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=St8BvJwDGYNErfkUaXsu9O4OTnEpCSyBDCxXOVLKcp4=;
        b=q1R5T2Fqv9ynN0YgqQhPJ8/xZ5XpPsdvhmIkYGeC49mtwu9VYCMYOFlALVwPTx2WP2
         i/WfRDXJ52I90sy4io+GWof76+wyBbmLdXCv09Ofix51Mzag8x1ZWIpwMzv0RWZEI9QP
         /ugzFLWiSejCAro84RTAOMLfgrR/6VaeUm9/xuOr4S2FH84JRo5gnhO3vsmMOzvTrH9A
         CeYObQ20qxE8ILVk4oARn6cR4FIe6ZF378K4xaEJe6Ir+O6WbMG/mdX+VfkoK7bZbdnT
         28V7gOubog562AXOaPo5tbZFAR75oSF6Q9lb39yGtgCKDKc0sm6GnSFWJXROwvCD7A2e
         /lHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021295; x=1798626095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=St8BvJwDGYNErfkUaXsu9O4OTnEpCSyBDCxXOVLKcp4=;
        b=Avuj+sA0vyad/6ciWAgp6CDpvet47m/S4szqul4qo74ghrYpVQjCxs4dKbcULe3Pyk
         bEkxhgp7QIq7Nkdr7vE4Vak53h6ywadnWEke2xC4FMGtFfTChb2Gdftsp7WAczJDzTkq
         I5gi11RCJSzZFWIHpg1q7aQ/S8wZwAq/DKWg3YRHnQ/kYl06ZYICjw8DCcEzb7vx+eoY
         HgU2bwNN3UJS6od111Y+EE9yWc+nXJqYmUOciP2BmA/IpeJ4cDnsT8NEYqsqhBiYR7Iv
         Q1B0rgPhKNRyLFLs25vHpuRS4hu7lAX8mQOY3jF1FJqx+paeK6zgSE4defSgu4Icts1t
         guTg==
X-Forwarded-Encrypted: i=1; AL+hErFAh4HzsS/PtVQnZO+033ndLYug744OmO4pSzfgAn6X1YDwLp99S7nXYIoni0xS41N+05UIHOLjFA==@kvack.org
X-Gm-Message-State: AB4q+uE6ZTemVraTwCRPYl5X0+V1RjIefEk/aBxrIJOJkL7K6G1oaG0V
	Sr8XtVdbm2ed1U7WdM+AWhhQl2LMkxoFW/Jc8zZFsiAUQAQ16f0tRUk8
X-Gm-Gg: AZFdTZfNlfQyJLuxloDLJFjEuyEXelIIlE5B+E71YJotKvlAFlraR2Z8oqfrRTotbBL
	cWkmE0yjybstgiIE827bmp8H88Uex7RPOF0RwxHkR4EIVzRuaVYxi+v/zf4r832LXyypD7he7td
	O1HffJnoiYHg4SVHbbGS3OAGwVgr7AGkEqXkHNQoXmueIwAN/NMKdyFHqnavy0WF+UymujEMik2
	qULJL8/JuI9eRDS7Vw+NnpJWf2FUvpxZ2pevHkWACy2sQMF9hpc+ygftzFvrlQRLha+DsXP0CVt
	Y3ERFigKGaVaMjz9urwlglTryIK0j+1a7WyASjDGqBIFaCE9qc9XCTKD1YNg9t7UUDostkf33e+
	GFod8xhox7kHfuJYdSeBGbAg/PNmCqWP4CqWzH+cBf92xUVi9iCFed51bLLaGmnbceMNHRJZiNp
	DveuwrjeKSWFq58zZD1XJkKQ50WTDW+qKvoWO9ARLdeelRWrD9GYLchLCJoxmRap5da7LrC6mcO
	Skc9pienANkyhAJG0NL6eKmNlwwTK/WxBKk4mviGtL8HwfeYHRzZmy/hLtYobQhfQDCn2Sjpf0t
	ft7eNl3OrobWxgsCvUwQLn5ozvsZD6RMofIcOvjZx8+3C3PDXysZpKLNXxmW/GWa0dznCQ7UoHd
	5xPzBzrjR37ozIx0mZDZSSWqqsjo+hWGui45ZCVCz0vbqqvAsJfMrAh23gt+LZ3AtRpstuqG+/S
	qGFIHboV0qjiQ3D6RVjiU=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38b27906c26mr6898034eec.26.1798021294864;
        Wed, 23 Dec 2026 02:21:34 -0800 (PST)
Received: from localhost ([2401:4900:c40a:f886:c5d3:fb4d:6e1d:238e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm10032131eec.0.2026.12.23.02.21.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 02:21:34 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>,
	Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Wed, 23 Dec 2026 15:51:26 +0530
Message-ID: <20261223102126.39446-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
References: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D05E1A0003
X-Rspam-User:
X-Stat-Signature: 8yyw7c5b4w5sdpzncht3nih1nmupuhyy
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798021296-247609
X-HE-Meta: U2FsdGVkX19xBxxCDXwt5dozVQNoKTUYthKKeRRv4ysSZCU/GCC0wf+fAnwLm5kZtSMgcTV7huy9cBr98Q3Vi2mABfor7YiHvQ4SEcPGabLznSa2KsHTpVU+EBxsEFmQLUGSaWVKvdD5YOlExtocLKngEBSGW6/eXudR3ZwYOhuxkIBQdDLOe3QsgDZQSU8slpFTtBWJaRV0Yk47KpeZYzUgePhQ1Lq5cgRzJ3raa0v+LkaztTM6gq0D7o+Bjjgz+SQwXg/jyYXWLWPtKiO3/4inr6Vyywz2pLNOGMMWnnQJKoP1r4nrhyHjpgTtEaM71V0tvEg/NfFDfINcIcd5cp3EnVT5kFbv1f4gRaygfr2OpKsp3gnH1ap2h/zP5ZORKsYZ7azTYYrakNPgDTN/F34iFObnjxWmlOYxb3jBFoldLsWH6qKIwyj4L2H4o65pS96+0OENCD3e6U1/4ELQOrnAL/99wYyd+ZguxURjiyqRNbN6g+fTWCTSZDtgdDgbbXBJ05gNhaabXMu3yTI4LUX0AMi5H86XSt6bWV9BwzXdSfgg/e8hQJ9aokQyGoBd2zKXdGpusRKfKteWG274FFVpl7/HXoUayLCSEeUVlWNUj/Lu9IQN7xUYTsoaLlOXvTAH0ox3PJlWRcgZX06hfJ0ZH6tLo0s39gq8N/xN++3dZwhb2KvgkGYfgAVHt/enMnmtvv/OKh7HBirNVxaaW71vX/oVEyzi7FGivUWsaoWefeE51+YhK1qo5PYVx7F9CI8fS7G9LSWNdX+MG6Wu7vtNxhN3ne/3/yl0P0srcWkSxK+rLTxPc+8nfH1VEbQpAWJrw3FgK+br0DS/j2yI31GzZqTk/oJs9N+f2VXi/YmsGLC7A0KrN3hq4+cdnjWQL9DlkAJCY5RfVZ0JukAkNRF7gd3PtSRtzpWOxhYj2W3wPZS8zwxg3uLAlZbsRwLgttcj7wv8OPzU6AjLBlc
 mbANkJyg
 6FAqJ3365Bqh8iygEHNXkAMnMYGqU+58vaBDy80k/7q9AgAjC9nck1TBou+4hkHU/npusyYkhJOhvEDrG3e6jv+tcHBBGKSZ3n/i3QmS0ZeC7uP4kDKKLK+ibpYzbISTbxeDOYVnRKAkUmRsK++B+33J+Lqp5QnojRWCfpK/gN1bDFDXsvVQoFrbfWPe6P6isxWcmWYqbeNBh4oF4WfS5q5/pKB91ovC/oq2y4dR4F7yfWXH0elcSl1nuUKghwFhciuN/G33xgpv9hjNMJBMGoTLLmZeABTfI27AtS/vaj5ctc5lFk4EWDc9D/sJg5jCIjaIb/PaEnPIq7XMfiTZVvSUjbFSC+rKZoa6fuyIA1kt7m+yIGIjR0N5AiIeGKP3zaYlIOGu+zTFtwtO3SIk+CS0pqJLGKE24v0yXiTerdzO692izTXp6VWv0kev+vhFdrCappIMMueB7PgsVcUadrkiSU9HAB8WMTV6cmWbpekmmWSPzKJC3XeQKAE6qUSy80gTekYo+2yr0g9NHqDXBo5EV3ndxr3ux9BzdJkC99sglhc9Gm8KIzi6FSMMJERBq+bVU4pzv7wgfy7bsBDnIPTb6QdUrUCABQerZvU2vCaNAXAorJchj5bY7Snqr85PSVMmFJqX18H7GKc0mVpM+PmMi2XZ0EBMBvGbDhWWEFm9arFtTj3Ia/o75WCjBELsCSIzb6l9S3EMfCKY44D/pfAf9WmZ86p1u/bKE99FCzK2e5u0SWW+2pWdFQZnCp8I3753WIW/Y4Gshi2E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xiubo, hi Alex,

Sorry for the slow reply, I was away last week.

Alex, thanks for the review and for picking up both patches.

> To be safe it's better to send a V2 to address this.

Both patches are in ceph-client/testing now (7ccf52823ddf and
52117d176e39). Would you like a v2 of patch 1 that also drops the
<linux/pagemap.h> include, or a small patch on top of testing? I'll
send whichever is easier for you.

Thanks,
Aditya

