Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AF66606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 20:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfT+3+8e
Received: by kanga.kvack.org (Postfix)
	id 390B56B05B8; Sun, 29 Nov 2026 15:22:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 31AF56B05B9; Sun, 29 Nov 2026 15:22:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E20F6B05BA; Sun, 29 Nov 2026 15:22:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DCA486B05B8
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:22:25 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4D7E11A0153
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:22:25 +0000 (UTC)
X-FDA: 85489279050.23.ACF0AF0
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf27.hostedemail.com (Postfix) with ESMTP id 606084000A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:22:23 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yfT+3+8e;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795983743;
	b=dLdnWr1DUfx2TzhR+tyWH7b7GSS//pnEGQ+/Jsfds7AgAb/P2AQICHoolzzDZ7xlPska+l
	0qLx40lYF9nFl6zhXOj4QAS+vQz/VK7+ET7KAOubMYhafDoNFZoNCgda8ShmCoQTQ4ioir
	Kig6P4HyDxHwR8eRrA2uGqi9mO8M/oE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795983743;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Hsdfxd/0c1+6MLhJ4rlSqjJbMFtePqVxCWpgSrABWWM=;
	b=Zm2Rjq+edbOflEPB4Mg1TszINcksuhv8H4JP2+I5DZPk2NK9FjLLvFuqUoJMQtowGenBsm
	YN7Z3iT/FX4t2/rYorgYwYrCAfoRvwLPplWXfz4Cc0TGY8nhlaIbKf83NhfVXOgqYOdeI0
	Oc7cr7igjVL2Lvhjv9H9l15ehvXCY3E=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yfT+3+8e;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491846221ffso8594740f8f.3
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795983742; x=1796588542; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hsdfxd/0c1+6MLhJ4rlSqjJbMFtePqVxCWpgSrABWWM=;
        b=yfT+3+8eIlCPLuhujPGkEWJT4SbHAZbnX0WtmpeU+PJsl01N7VrE//esWNkkcQauuw
         9yKOYTzVyYL6P24EeaeWe41NhUjHqDDSoZna4LsgqhXRm/45QEKv5DdhzpW3XJtrVkvb
         zgGVyYYvwe7DVnqpidSRphP/jnvpP9aUkwX5+WnhWlyQfTJztpDvNzg4pDAceE9zo2WD
         76GlcgCKgN3bvXm/PCwP5n9wGjxW00JS1VVBwkMJpiFvu6YvKzJieehMyo0vE4n5AyiC
         SKr+PUrPKaMg+K+zV+va+hGixvLHtsN74LqV7iCImscNNyuv1bLpe1ERIGBm+oLNNUot
         lLNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795983742; x=1796588542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hsdfxd/0c1+6MLhJ4rlSqjJbMFtePqVxCWpgSrABWWM=;
        b=svUoZOuUBpaKguLl4A44vHmoILmVltEbpGJHDt7hHSssaZN/EnB6GoPZyfPaC6MCzT
         z3R7sYVpX5TSSYlZx6XIfJUkiwraGQHg5adM725to+RRwe69j/+umGYJUb0jhTi5OCNB
         YTDhM6OgeqANgAty38fahttXZrkWjnDLZq6QQX6qPAISZ+Hzeza4wHCcgMRcDQS8dCPH
         rK0a1Xew0Y+4U2J5cjChGhi1cxMGrCDUnoIscRMz8DcM8BWmetXN88g+tbZ8iPmGSRRY
         Y2B2tj+zIQ536ZbKXiRyB3OveXl7Xf7+rGx0wnlUK5z0YB9nJR9kgHPm7GM4okjzoVTE
         C3Ig==
X-Gm-Message-State: APuU4Z+toInXk5Ihs/ttL10MsKkCHmqsoOoCwbuaOD01s6p6/oCjdMBX
	ah99YTrTJ38bPOkwvfreVJW4rpHi3RL0V6Jx1F9488MqtAcQnRHWqQtZ
X-Gm-Gg: AZFdTZfXjM/ZVB8lQLO4i/DKE40LidtpEKCe/8n065Y7+WyF0gPn69QsuSazgPvu2Ys
	+ag/tkSwv9CxvtwU2+PfG5QG2Szb2P0t+kBA9zBXs92ASHAYxUhEFCFgr+xfe1PSh/SZsSxsmr8
	bXSNXyHgQs1mn7oDjCIATGujL5VwVTPBq9AfpqTlLhcDIUu2jPdkknqigyHPAXMiRUKG50sMPYw
	VQt8NSra+wbjWTg68fZM5WwjE0lwyK1p4J9pZ8u5XDOv/NeTao051aX5tCRB/FaQ48ulKWl9paS
	bplNMHmr+CevOr3TN236sYYz0ZTib+P2aw2sorQMx0vh/kAni9RSoYGOHStXCXghtAD5ufvLTrN
	a3gwHZYA+1ocMzVMnDTczMwBq9J2xrwvWTFoiKbBYo9vJt4KAb/se9jg55OsG1NMvBw0Bibt0pB
	VyA1CP90JvEiQOm0wwxuMHpGl7lDpsWdmL/Gp8rSDr0YFrM2P0/dpnz10UcCDpUG41aj0sN5+/G
	QqIUeC8tKJ3nz2cF6apy1GNQ5+pMtrcE7u4wVuGs3w3zCxdFUdduMOPr15Zfv33720d6eDbBDy+
	DZ2FnPmfeulX9k8ktqMOaVhU
X-Received: by 2002:a05:6000:2c13:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4abaac57beamr61789745f8f.2.1795983741738;
        Sun, 29 Nov 2026 12:22:21 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm58790707f8f.30.2026.11.29.12.22.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:22:21 -0800 (PST)
Message-ID: <b3e07f61-017e-4aec-bf96-68129a401bdc@gmail.com>
Date: Sun, 29 Nov 2026 21:22:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/32] mm/khugepaged: store new folio before adding it to
 LRU
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 606084000A
X-Rspam-User:
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: xs1az9sg3mwqxfyz67yrznqudzcr94t3
X-HE-Tag: 1795983743-515676
X-HE-Meta: U2FsdGVkX1/7CVkZNQUgqQOUsWJOfmRjtxehLORd7gdQYwPa2vk7kWeaj26lHRlaani0t8Fw3ppqwdY6XSqRjOfqArttHcIxKXC8WPeHHZK6ut0Vtb9E3TFVZ5neRSbQ03Q8qYYofNH8KvX24WMyHe74isPRWlwaKiGje+RY5xaWmIVxN1xOgoOP3+Ik/8+XbnaMAT5cjv9L1XIfxc442mwjKeEEWX877bDy52CZr7nptbD15DkZLcb0BVi9RhBc48EX4N6V046eleaFbYgCx5uvroUFB7ulohepRvtQ6SdD5XkLrVnxbz+maMrb3ZyfASUtMKcdXxlB2CBjyzOBF6K5sBKpLm+CicTWhxT9taOTklb2ZqQnfLVKDZryXrurRA+0StU+P+dNQmR8X1HKNLSldMm5+uC2d1xV5/idBrowjqwiFo2FI2XViGk/17fVO+MtkdJkn+ATrvp5A3lhyhiXbWLafD13y4+xNNjuEy59/IECoA2yzFB/S0bEoSmc8VvCGpmWylKSPCIC/GuKl9Rd8/GD6JSyC/ZPiyGfCkFiRYkFHiUUE/s3OJLJdHzcSjgpvhseSoK5tbUWARDXN/EbFVLvr8ohMlvYExlIoBdZllVk9j0zWewVSjP0mOuAA8bg8QoI2KVwF6RhE62brkhhdqlFW2fE7k1SVek+LjmZvptWh2WEZYLhf9YbTp3qDX9RdTtwM/lePwCqBMirkuvlAJohrSgq0ETE+2EBs21iFuqE9I3FRited0MkMq6G6Zio6r8vSgYkNrdBEWh6VRgcg5jR2k+tcZfIttqUaidbbUe5mp1Inm681kG+DAn9PVAZY/1HXkI8T+9O4/7P+OBKn6C/1aFriggT76ldQV4N7OJETz2R2qxZNAvSLBsmblWCurMzxD6CaYNKuCKOORvNklbacJIiRs/GwXFCs45ba/KGEmSGMaRFcCB1lJJZ9hrLJZmZtD2+WCHrgpv
 2ePNQwiq
 poOiA/5eZjErgyeZCuqlG3bBo4cTkrxMnN935JvUWDZWSbJ8+xWap56z5K2sAULUtuDJViDelaocL0YBdiGzntUi2ePGJUOrzckN/PzE5wD25e+S+pp4wo7m37Emln5Pxwbg67R1rc7Wd69dqstWG3Dhl7Iz7La5QzlcaIwfUkNwkAFUFNw85bhgA+Vxk7CjfiMrBqKHWvYsEAyPZHgrsuvMz3YtNt3BKrDvwKWklqkyuW0lvt1fgZDtWVuo2U39xcYGrmngs8szoVcqQhlNCsWkgy2tG/7+GwqXoW3Y8VLsGEbVlUNh3CNA3MV8tntHaTaXoNf3vr0+uwJM7moGeJ/Prjc+mVU6+u1EpteDMGq8pxmBWKVPsw/u+BVFHPemM3bFxkj3N1RCyEeie0bvCfqBOt51CdGDb4OSPKxhTvMnQO9ezhmvcdCNB0xU9DAoXqabM55U1JT6awEBIFmyUQXL6mkYKOByyH8S7qw3jRCbysSSk2sEP1Aj6GFnw+4BDfRT7IcD39CeM0qxL2cSntf6RPav78VSxWXUTgCxoX4Rv2riy8ko9xRTWzgrrtJWUqvdYVmSh+UBtEwCsaisiMNffaJp12DrJRTy1L1rFyqdN3zz+pTCbtuM08ojhf4Hj44D8ms6cakK1ghElp0pOPSbVrM1N69bbr+v2ZD3rmSXJCNTN0Unn2DuNSzc0uT4N9AfzcxZDbpZR7UOVPonDFfdJbGfWKw+BJFM4wZTbzOCIVExlWwR3ZmNTH58KNLTloSf0LCscL5H0Oys8lAntGftXfQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() adds the new folio to the LRU before adding it to the
> page cache. If SHM_LOCKed, the folio will be added to the unevictable
> LRU. A concurrent SHM_UNLOCK walks the page cache to make all folios
> evictable again, and can miss the new folio:
> 
>     collapse_file()                  SHM_UNLOCK
>     ===============                  ==========
>     folio_add_lru(new_folio)
>       /* unevictable */
>                                      shmem_unlock_mapping()
>                                        /* misses new_folio */
>     xas_store(&xas, new_folio)
> 
> Consequently, if SHM_UNLOCK races with a collapse in a SHM_LOCKed SysV
> shared memory segment, the new folio can get stranded on the unevictable
> LRU.
> 
> Let's improve it by adding the new folio to the LRU only after adding it
> to the page cache.
> 
> There is a more fundamental race that must be sorted out to fix this
> completely: check_move_unevictable_folios() skips folios that are not on
> the LRU without taking the lruvec lock, while lru_add() checks evictability
> before marking the folio as being on the LRU. That affects all folios that
> are added to the LRU, and requires a more generic fix.
> 
> This has low urgency, as it only strands a folio on the unevictable LRU.
> No need to CC stable.
> 
> Fixes: a2e17cc2efc7 ("mm/khugepaged: maintain page cache uptodate flag")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

